import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:starry_app/features/authentication/ui/signup/bloc/signup_bloc.dart';

class SignupPersistenceService {
  static const String _singupProgressKey = 'INCOMPLETE_SIGNUP_PROGRESS';

  Future<void> saveSignupState(SignupState state) async {
    final prefs = await SharedPreferences.getInstance();

    final jsonString = jsonEncode(state.toJson());
    await prefs.setString(_singupProgressKey, jsonString);
  }

  Future<SignupState?> getSavedSignupState() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_singupProgressKey);

    if (jsonString == null) {
      return null;
    }

    try {
      debugPrint("Persist State ====> $jsonString");
      return SignupState.fromJson(jsonDecode(jsonString));
    } catch (e) {
      return null;
    }
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove(_singupProgressKey);
  }
}
