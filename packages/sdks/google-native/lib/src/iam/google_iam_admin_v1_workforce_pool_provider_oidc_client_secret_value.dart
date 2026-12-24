// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Representation of the value of the client secret.
class const GoogleIamAdminV1WorkforcePoolProviderOidcClientSecretValue({
  /// Input only. The plain text of the client secret value. For security reasons, this field is only used for input and will never be populated in any response.
  final pulumi.Input<String?>? plainText,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'plainText': ?plainText};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      plainText: pulumi.decodeOptionalInput(
        map['plainText'],
        pulumi.decodeString,
      ),
    );
  }
}
