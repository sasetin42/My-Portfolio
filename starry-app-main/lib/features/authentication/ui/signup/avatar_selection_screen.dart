import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:starry_app/app/app_state/bloc/bloc/authentication_bloc.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/features/authentication/ui/signup/bloc/signup_bloc.dart';
import 'package:starry_app/core/components/buttons/button_icon.dart';
import 'package:starry_app/core/components/buttons/buttons.dart';
import 'package:starry_app/core/components/dialogs/dialog_service.dart';
import 'package:starry_app/core/utils/text.dart';

class AvatarSelectionScreenBloc extends StatefulWidget {
  const AvatarSelectionScreenBloc({super.key});

  @override
  State<AvatarSelectionScreenBloc> createState() =>
      _AvatarSelectionScreenBlocState();
}

class _AvatarSelectionScreenBlocState extends State<AvatarSelectionScreenBloc> {
  final List<String> avatars = [
    AssetsImage.avatarBoy1,
    AssetsImage.avatarBoy2,
    AssetsImage.avatarBoy3,
    AssetsImage.avatarGirl1,
    AssetsImage.avatarGirl2,
    AssetsImage.avatarGirl3,
  ];

  int? selectedIndex;
  File? _imageFile;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      final file = File(pickedFile.path);

      // Dispatch an event to process/compress if needed
      setState(() {
        _imageFile = file;
        selectedIndex = null; // Clear asset selection
      });
    }
  }

  void _submitAvatar() {
    if (_imageFile != null) {
      context.read<SignupBloc>().add(
        SignupEvent.uploadAvatar(imageFile: _imageFile),
      );
    } else if (selectedIndex != null) {
      context.read<SignupBloc>().add(
        SignupEvent.uploadAvatar(assetPath: avatars[selectedIndex!]),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select an avatar or upload an image"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignupBloc, SignupState>(
      listenWhen: (previous, current) {
        return previous.uploadAvatarStatus != current.uploadAvatarStatus;
      },
      listener: (context, state) {
        if (state.uploadAvatarStatus == OperationStatus.loading) {
          DialogService().showFullScreenDialog();
        } else if (state.uploadAvatarStatus == OperationStatus.failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Failed to upload avatar: ${state.errorMessage}"),
              backgroundColor: Colors.red,
            ),
          );
        } else if (state.uploadAvatarStatus == OperationStatus.success) {
          DialogService().closeAllDialogs();
          context.read<AuthenticationBloc>().add(
            AuthenticationEvent.userLoggedIn(
              token: state.authToken!,
              userType: state.userType,
            ),
          );
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  Image.asset(AssetsImage.logoBlackRow, width: 100),
                  const SizedBox(height: 40),

                  const HeadingTextUtil(
                    text: 'Create Your Starry Identity',
                    size: HeadingSize.small,
                    fontWeight: FontWeight.w700,
                    customFontSize: 18,
                  ),
                  const SizedBox(height: 20),
                  BlocBuilder<SignupBloc, SignupState>(
                    builder: (context, state) {
                      // final isLoading = state is UploadingAvatar;

                      return Stack(
                        alignment: Alignment.center,
                        children: [
                          ClipOval(
                            child: _imageFile != null
                                ? Image.file(
                                    _imageFile!,
                                    width: 140,
                                    height: 140,
                                    fit: BoxFit.cover,
                                  )
                                : selectedIndex != null
                                ? Image.asset(
                                    avatars[selectedIndex!],
                                    width: 140,
                                    height: 140,
                                    fit: BoxFit.cover,
                                  )
                                : Container(
                                    width: 140,
                                    height: 140,
                                    color: Colors.grey[200],
                                    child: const Icon(
                                      Icons.person,
                                      size: 60,
                                      color: Colors.blue,
                                    ),
                                  ),
                          ),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 40),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: avatars.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3, // 2 columns
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                    ),
                    itemBuilder: (context, index) {
                      final isSelected = selectedIndex == index;
                      return Material(
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () {
                            if (selectedIndex == index) {
                              setState(() {
                                _imageFile = null;
                              });
                            } else {
                              setState(() {
                                selectedIndex = index;
                                _imageFile = null;
                              });
                            }
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: isSelected
                                  ? Border.all(
                                      width: 2,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.secondary,
                                    )
                                  : null,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadiusGeometry.circular(12),
                              child: Image.asset(
                                avatars[index],
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),

                  Row(
                    children: [
                      const Expanded(
                        child: BodyTextUtil(
                          text:
                              'Pick an avatar you like, or upload your own photo. Make your Starry Catch account feel just like you.',
                          customFontSize: 14,
                          textAlignment: TextAlign.center,
                          size: BodySize.small,
                        ),
                      ),
                      ComponentButtonIcon(onTap: _pickImage),
                    ],
                  ),
                  const SizedBox(height: 40),
                  const SizedBox(height: 40),
                  BtnPrimaryUtil(
                    onTap: _submitAvatar,
                    width: 200,
                    borderRadius: 10,
                    fontWeight: FontWeight.w700,
                    txtButton: 'Select Avatar',
                  ),
                  const SizedBox(height: 16),
                  //
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
