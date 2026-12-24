// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AkriConnectorsSecret properties.
class const AkriConnectorsSecretResponse({
  /// The application-defined alias for the secret.
  required final pulumi.Input<String> secretAlias,

  /// The key in the secret to be mounted.
  required final pulumi.Input<String> secretKey,

  /// The name of the secret to be mounted.
  required final pulumi.Input<String> secretRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretAlias': secretAlias,
      'secretKey': secretKey,
      'secretRef': secretRef,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretAlias: pulumi.decodeInput(map['secretAlias'], pulumi.decodeString),
      secretKey: pulumi.decodeInput(map['secretKey'], pulumi.decodeString),
      secretRef: pulumi.decodeInput(map['secretRef'], pulumi.decodeString),
    );
  }
}
