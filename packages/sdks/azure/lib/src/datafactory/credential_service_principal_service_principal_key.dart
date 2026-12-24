// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CredentialServicePrincipalServicePrincipalKey({
  /// The name of the Linked Service to use for the Service Principal Key.
  required final pulumi.Input<String> linkedServiceName,

  /// The name of the Secret in the Key Vault.
  required final pulumi.Input<String> secretName,

  /// The version of the Secret in the Key Vault.
  final pulumi.Input<String?>? secretVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkedServiceName': linkedServiceName,
      'secretName': secretName,
      'secretVersion': ?secretVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkedServiceName: pulumi.decodeInput(
        map['linkedServiceName'],
        pulumi.decodeString,
      ),
      secretName: pulumi.decodeInput(map['secretName'], pulumi.decodeString),
      secretVersion: pulumi.decodeOptionalInput(
        map['secretVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
