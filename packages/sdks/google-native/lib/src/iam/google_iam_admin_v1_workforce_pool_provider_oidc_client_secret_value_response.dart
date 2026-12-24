// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Representation of the value of the client secret.
class const GoogleIamAdminV1WorkforcePoolProviderOidcClientSecretValueResponse({
  /// Input only. The plain text of the client secret value. For security reasons, this field is only used for input and will never be populated in any response.
  required final pulumi.Input<String> plainText,

  /// A thumbprint to represent the current client secret value.
  required final pulumi.Input<String> thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'plainText': plainText, 'thumbprint': thumbprint};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      plainText: pulumi.decodeInput(map['plainText'], pulumi.decodeString),
      thumbprint: pulumi.decodeInput(map['thumbprint'], pulumi.decodeString),
    );
  }
}
