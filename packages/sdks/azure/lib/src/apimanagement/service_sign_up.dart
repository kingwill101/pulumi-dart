// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_sign_up_terms_of_service.dart';

class const ServiceSignUp({
  /// Can users sign up on the development portal?
  required final pulumi.Input<bool> enabled,

  /// A `termsOfService` block as defined below.
  required final pulumi.Input<ServiceSignUpTermsOfService> termsOfService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'termsOfService':
          pulumi.Input.mapInputValue<
            ServiceSignUpTermsOfService,
            Map<String, dynamic>
          >(termsOfService, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      termsOfService: pulumi.decodeObjectInput(
        map['termsOfService'],
        ServiceSignUpTermsOfService.fromMap,
      ),
    );
  }
}
