// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AkriConnectorTemplateHelmAuthSecretRef properties.
class const AkriConnectorTemplateHelmAuthSecretRefResponse({
  /// The key of the password in the secret.
  required final pulumi.Input<String> passwordKey,

  /// The name of the secret.
  required final pulumi.Input<String> secretRef,

  /// The key of the username in the secret.
  required final pulumi.Input<String> usernameKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'passwordKey': passwordKey,
      'secretRef': secretRef,
      'usernameKey': usernameKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      passwordKey: pulumi.decodeInput(map['passwordKey'], pulumi.decodeString),
      secretRef: pulumi.decodeInput(map['secretRef'], pulumi.decodeString),
      usernameKey: pulumi.decodeInput(map['usernameKey'], pulumi.decodeString),
    );
  }
}
