// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LinkedServiceSqlManagedInstanceKeyVaultConnectionString({
  /// Specifies the name of an existing Key Vault Data Factory Linked Service.
  required final pulumi.Input<String> linkedServiceName,

  /// Specifies the secret name in Azure Key Vault that stores SQL Managed Instance connection string.
  required final pulumi.Input<String> secretName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkedServiceName': linkedServiceName,
      'secretName': secretName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkedServiceName: pulumi.decodeInput(
        map['linkedServiceName'],
        pulumi.decodeString,
      ),
      secretName: pulumi.decodeInput(map['secretName'], pulumi.decodeString),
    );
  }
}
