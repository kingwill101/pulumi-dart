// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceSignUpTermsOfService({
  /// Should the user be asked for consent during sign up?
  required final pulumi.Input<bool> consentRequired,

  /// Should Terms of Service be displayed during sign up?.
  required final pulumi.Input<bool> enabled,

  /// The Terms of Service which users are required to agree to in order to sign up.
  final pulumi.Input<String?>? text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consentRequired': consentRequired,
      'enabled': enabled,
      'text': ?text,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consentRequired: pulumi.decodeInput(
        map['consentRequired'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      text: pulumi.decodeOptionalInput(map['text'], pulumi.decodeString),
    );
  }
}
