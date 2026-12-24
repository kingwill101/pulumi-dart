// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IntegrationRuntimeSsisExpressCustomSetupCommandKeyKeyVaultPassword({
  required final pulumi.Input<String> linkedServiceName,

  /// A map of parameters to associate with the Key Vault Data Factory Linked Service.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Specifies the secret name in Azure Key Vault.
  required final pulumi.Input<String> secretName,

  /// Specifies the secret version in Azure Key Vault.
  final pulumi.Input<String?>? secretVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkedServiceName': linkedServiceName,
      'parameters': ?parameters,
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
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      secretName: pulumi.decodeInput(map['secretName'], pulumi.decodeString),
      secretVersion: pulumi.decodeOptionalInput(
        map['secretVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
