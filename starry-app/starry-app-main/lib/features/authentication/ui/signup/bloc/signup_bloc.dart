import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/app/app_state/services/auth_session_manager.dart';
import 'package:starry_app/features/authentication/data/repositories/authentication_repository.dart';
import 'package:starry_app/features/authentication/domain/model/auth_session_model.dart';
import 'package:starry_app/features/authentication/domain/model/request/user_profile_request.dart';
import 'package:starry_app/app/app_state/services/signup_persistence_service.dart';
import 'package:starry_app/core/utils/result.dart';
part 'signup_event.dart';
part 'signup_state.dart';
part 'signup_bloc.freezed.dart';
part 'signup_bloc.g.dart';

class SignupBloc extends Bloc<SignupEvent, SignupState> {
  final AuthenticationRepository _authenticationRepository;

  final SignupPersistenceService _signupPersistenceService;
  final AuthSessionManager _authSessionManager;

  SignupBloc({
    required SignupPersistenceService signupPersistenceService,
    required AuthenticationRepository authenticationRepository,
    required AuthSessionManager authSessionManager,
  }) : _authenticationRepository = authenticationRepository,

       _authSessionManager = authSessionManager,
       _signupPersistenceService = signupPersistenceService,
       super(SignupState.initial()) {
    on<_CreateAccount>(_onCreateAccount);
    on<_CreateAccountTextFieldChanged>(_onCreateAccountTextFieldChanged);
    on<_OtpSubmitted>(_onOtpSubmitted);
    on<_OtpTextFieldChanged>(_onOtpTextFieldChanged);
    on<_ResendOtp>(_onResendOtp);
    on<_SetupAccount>(_onSetupAccount);
    on<_UploadAvatar>(_onUploadAvatar);
    on<_FormFieldChanged>(_onFormFieldChanged);
    on<_CheckRestoredAuthToken>(_onCheckRestoredAuthToken);
    on<_ClearSignupFlow>(_onClearSignupFLow);
    on<_ResetFlowStatus>(_onResetFlowStatus);

    add(const SignupEvent.checkRestoreAuthToken());
  }

  Future<void> _onResetFlowStatus(
    _ResetFlowStatus event,
    Emitter<SignupState> emit,
  ) async {
    if (event.flowToReset == SignupFlow.createAccount) {
      emit(state.copyWith(createAccountStatus: OperationStatus.initial));
    } else if (event.flowToReset == SignupFlow.otpVerify) {
      emit(
        state.copyWith(
          verifyOtpStatus: OperationStatus.initial,
          requestResendOtpStatus: OperationStatus.initial,
        ),
      );
    } else if (event.flowToReset == SignupFlow.setupAccount) {
      emit(state.copyWith(setupAccountStatus: OperationStatus.initial));
    } else if (event.flowToReset == SignupFlow.uploadAvatar) {
      emit(state.copyWith(uploadAvatarStatus: OperationStatus.initial));
    }
  }

  Future<void> _onCheckRestoredAuthToken(
    _CheckRestoredAuthToken event,
    Emitter<SignupState> emit,
  ) async {
    final savedState = await _signupPersistenceService.getSavedSignupState();

    if (savedState != null) {
      final token = await _authSessionManager.getSession();

      if (token != null) {
        emit(
          savedState.copyWith(
            authToken: token.token,
            createAccountStatus: OperationStatus.initial,
            uploadAvatarStatus: OperationStatus.initial,
          ),
        );
      }
    }
  }

  Future<void> _onClearSignupFLow(
    _ClearSignupFlow event,
    Emitter<SignupState> emit,
  ) async {
    emit(SignupState.initial());
  }

  Future<void> _onCreateAccount(
    _CreateAccount event,
    Emitter<SignupState> emit,
  ) async {
    emit(
      state.copyWith(
        currentFlow: SignupFlow.createAccount,
        createAccountStatus: OperationStatus.loading,
        errorMessage: null,
        verifyOtpStatus: OperationStatus.initial,
        requestResendOtpStatus: OperationStatus.initial,
        errorResendOtp: null,
      ),
    );

    final result = await _authenticationRepository.signup(
      email: event.email,
      password: event.password,
    );

    switch (result) {
      case Ok():
        emit(
          state.copyWith(
            createAccountStatus: OperationStatus.success,
            currentFlow: SignupFlow.otpVerify,
          ),
        );
      case Error():
        emit(
          state.copyWith(
            createAccountStatus: OperationStatus.failure,
            errorMessage: result.error.message,
          ),
        );
    }
  }

  Future<void> _onCreateAccountTextFieldChanged(
    _CreateAccountTextFieldChanged event,
    Emitter<SignupState> emit,
  ) async {
    emit(
      state.copyWith(
        createAccountStatus: OperationStatus.initial,
        errorMessage: null,
      ),
    );
  }

  Future<void> _onOtpSubmitted(
    _OtpSubmitted event,
    Emitter<SignupState> emit,
  ) async {
    emit(
      state.copyWith(
        email: event.email,
        verifyOtpStatus: OperationStatus.loading,
        requestResendOtpStatus: OperationStatus.initial,
        errorResendOtp: null,
        errorMessage: null,
      ),
    );

    final result = await _authenticationRepository.verifyOtp(
      email: event.email,
      otp: event.otp,
    );

    switch (result) {
      case Ok():
        final session = AuthSessionModel(
          token: result.value,
          userType: UserType.student,
        );
        await _authSessionManager.setSession(session);
        final newState = state.copyWith(
          currentFlow: SignupFlow.setupAccount,
          verifyOtpStatus: OperationStatus.success,
          authToken: result.value,
        );

        emit(newState);
        // Persist this immediately so app-restart works
        await _signupPersistenceService.saveSignupState(newState);

      case Error():
        emit(
          state.copyWith(
            verifyOtpStatus: OperationStatus.failure,
            errorMessage: result.error.message,
          ),
        );
    }
  }

  Future<void> _onOtpTextFieldChanged(
    _OtpTextFieldChanged event,
    Emitter<SignupState> emit,
  ) async {
    emit(
      state.copyWith(
        verifyOtpStatus: OperationStatus.initial,
        // requestResendOtpStatus: OperationStatus.initial,
        errorResendOtp: null,
        errorMessage: null,
      ),
    );
  }

  Future<void> _onResendOtp(_ResendOtp event, Emitter<SignupState> emit) async {
    emit(state.copyWith(requestResendOtpStatus: OperationStatus.loading));

    final result = await _authenticationRepository.requestOtp(
      email: event.email,
    );
    switch (result) {
      case Ok():
        emit(state.copyWith(requestResendOtpStatus: OperationStatus.success));
      case Error():
        emit(
          state.copyWith(
            requestResendOtpStatus: OperationStatus.failure,
            errorResendOtp: result.error.message,
          ),
        );
    }
  }

  Future<void> _onSetupAccount(
    _SetupAccount event,
    Emitter<SignupState> emit,
  ) async {
    if (!state.isFormValid) {
      emit(
        state.copyWith(
          errorMessage: "Fill all the required fields",
          setupAccountStatus: OperationStatus.failure,
        ),
      );
      return;
    }

    debugPrint("form is valid");

    emit(
      state.copyWith(
        setupAccountStatus: OperationStatus.loading,
        errorMessage: null,
      ),
    );

    final request = UserProfileRequest(
      firstName: state.firstName,
      lastName: state.lastName,
      birthDate: DateTime(state.birthYear!, state.birthMonth!, state.birthDay!),
      gender: state.gender!,
      country: state.country!,
      email: state.email,
      termsAccepted: state.isTermsAccepted!,
    );

    final result = await _authenticationRepository.setupAccount(
      credentials: request,
    );

    switch (result) {
      case Ok():
        final newState = state.copyWith(
          setupAccountStatus: OperationStatus.success,
          currentFlow: SignupFlow.uploadAvatar,
        );
        await _signupPersistenceService.saveSignupState(newState);
        emit(newState);
      case Error():
        emit(
          state.copyWith(
            setupAccountStatus: OperationStatus.failure,
            errorMessage: result.error.message,
          ),
        );
    }
  }

  Future<void> _onUploadAvatar(
    _UploadAvatar event,
    Emitter<SignupState> emit,
  ) async {
    File? fileToUpload;

    if (event.imageFile != null) {
      // If user picked a file, process it
      fileToUpload = await processProfileImage(event.imageFile!);
    } else if (event.assetPath != null) {
      // If using an asset from bundle, copy it to temp folder
      final byteData = await rootBundle.load(event.assetPath!);
      final tempDir = await getTemporaryDirectory();
      final tempFile = File('${tempDir.path}/avatar_from_asset.jpg');
      await tempFile.writeAsBytes(byteData.buffer.asUint8List());
      fileToUpload = tempFile;
    }

    emit(state.copyWith(uploadAvatarStatus: OperationStatus.loading));
    final result = await _authenticationRepository.uploadAvatar(
      imageFile: fileToUpload,
    );

    switch (result) {
      case Ok():
        // clear the saved state
        await _signupPersistenceService.clear();

        emit(
          state.copyWith(
            uploadAvatarStatus: OperationStatus.success,
            currentFlow: SignupFlow.completed,
          ),
        );

      case Error():
        emit(
          state.copyWith(
            uploadAvatarStatus: OperationStatus.failure,
            errorMessage: result.error.message,
          ),
        );
    }
  }

  Future<void> _onFormFieldChanged(
    _FormFieldChanged event,
    Emitter<SignupState> emit,
  ) async {
    emit(
      state.copyWith(
        setupAccountStatus: OperationStatus.initial,
        errorMessage: null,
        firstName: event.firstName ?? state.firstName,
        lastName: event.lastName ?? state.lastName,
        birthDay: event.birthDay ?? state.birthDay,
        birthMonth: event.birthMonth ?? state.birthMonth,
        birthYear: event.birthYear ?? state.birthYear,
        country: event.country ?? state.country,
        isTermsAccepted: event.isTermsAccepted ?? state.isTermsAccepted,
        gender: event.gender ?? state.gender,
      ),
    );
  }
}

Future<File> processProfileImage(
  File file, {
  int maxDimension = 1000,
  int quality = 90,
}) async {
  final bytes = await file.readAsBytes();
  final image = img.decodeImage(bytes);
  if (image == null) return file; // fallback

  final resized = img.copyResize(
    image,
    width: image.width > image.height ? maxDimension : null,
    height: image.height >= image.width ? maxDimension : null,
  );

  final compressedBytes = img.encodeJpg(resized, quality: quality);

  final compressedFile = File(
    file.path.replaceAll(RegExp(r'\.\w+$'), "_profile.jpg"),
  )..writeAsBytesSync(compressedBytes);

  return compressedFile;
}
