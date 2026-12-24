// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachineKeyVaultCredential({
  /// The Azure Key Vault url. Changing this forces a new resource to be created.
  required final pulumi.Input<String> keyVaultUrl,

  /// The credential name.
  required final pulumi.Input<String> name,

  /// The service principal name to access key vault. Changing this forces a new resource to be created.
  required final pulumi.Input<String> servicePrincipalName,

  /// The service principal name secret to access key vault. Changing this forces a new resource to be created.
  required final pulumi.Input<String> servicePrincipalSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultUrl': keyVaultUrl,
      'name': name,
      'servicePrincipalName': servicePrincipalName,
      'servicePrincipalSecret': servicePrincipalSecret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultUrl: pulumi.decodeInput(map['keyVaultUrl'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      servicePrincipalName: pulumi.decodeInput(
        map['servicePrincipalName'],
        pulumi.decodeString,
      ),
      servicePrincipalSecret: pulumi.decodeInput(
        map['servicePrincipalSecret'],
        pulumi.decodeString,
      ),
    );
  }
}
