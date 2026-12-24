// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionConfigurationAuthenticationUsernamePasswordPassword({
  /// The plaintext password.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  required final pulumi.Input<String> plaintext,

  /// (Output)
  /// Output only. The type of the secret.
  final pulumi.Input<String?>? secretType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'plaintext': plaintext, 'secretType': ?secretType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      plaintext: pulumi.decodeInput(map['plaintext'], pulumi.decodeString),
      secretType: pulumi.decodeOptionalInput(
        map['secretType'],
        pulumi.decodeString,
      ),
    );
  }
}
