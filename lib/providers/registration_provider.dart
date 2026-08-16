import 'package:flutter_riverpod/flutter_riverpod.dart';

class RegistrationState {
  final String firstName;
  final String lastName;
  final String country;
  final String countryCode;
  final String phoneNumber;
  final String email;
  final String password;

  RegistrationState({
    this.firstName = '',
    this.lastName = '',
    this.country = '',
    this.countryCode = '',
    this.phoneNumber = '',
    this.email = '',
    this.password = '',
  });

  RegistrationState copyWith({
    String? firstName,
    String? lastName,
    String? country,
    String? countryCode,
    String? phoneNumber,
    String? email,
    String? password,
  }) {
    return RegistrationState(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      country: country ?? this.country,
      countryCode: countryCode ?? this.countryCode,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }
}

class RegistrationNotifier extends Notifier<RegistrationState> {
  @override
  RegistrationState build() => RegistrationState();

  void setStep1({required String firstName, required String lastName}) {
    state = state.copyWith(firstName: firstName, lastName: lastName);
  }

  void setStep2({
    required String country,
    required String countryCode,
    required String phoneNumber,
  }) {
    state = state.copyWith(
      country: country,
      countryCode: countryCode,
      phoneNumber: phoneNumber,
    );
  }

  void setStep3({required String email, required String password}) {
    state = state.copyWith(email: email, password: password);
  }

  void clear() {
    state = RegistrationState();
  }
}

final registrationProvider =
    NotifierProvider<RegistrationNotifier, RegistrationState>(() {
  return RegistrationNotifier();
});
