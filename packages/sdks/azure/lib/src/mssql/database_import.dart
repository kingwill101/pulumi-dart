// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseImport({
  /// Specifies the name of the SQL administrator.
  required final pulumi.Input<String> administratorLogin,

  /// Specifies the password of the SQL administrator.
  required final pulumi.Input<String> administratorLoginPassword,

  /// Specifies the type of authentication used to access the server. Valid values are `SQL` or `ADPassword`.
  required final pulumi.Input<String> authenticationType,

  /// The resource id for the storage account used to store BACPAC file. If set, private endpoint connection will be created for the storage account. Must match storage account used for storageUri parameter.
  final pulumi.Input<String?>? storageAccountId,

  /// Specifies the access key for the storage account.
  required final pulumi.Input<String> storageKey,

  /// Specifies the type of access key for the storage account. Valid values are `StorageAccessKey` or `SharedAccessKey`.
  required final pulumi.Input<String> storageKeyType,

  /// Specifies the blob URI of the .bacpac file.
  required final pulumi.Input<String> storageUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorLogin': administratorLogin,
      'administratorLoginPassword': administratorLoginPassword,
      'authenticationType': authenticationType,
      'storageAccountId': ?storageAccountId,
      'storageKey': storageKey,
      'storageKeyType': storageKeyType,
      'storageUri': storageUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorLogin: pulumi.decodeInput(
        map['administratorLogin'],
        pulumi.decodeString,
      ),
      administratorLoginPassword: pulumi.decodeInput(
        map['administratorLoginPassword'],
        pulumi.decodeString,
      ),
      authenticationType: pulumi.decodeInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageKey: pulumi.decodeInput(map['storageKey'], pulumi.decodeString),
      storageKeyType: pulumi.decodeInput(
        map['storageKeyType'],
        pulumi.decodeString,
      ),
      storageUri: pulumi.decodeInput(map['storageUri'], pulumi.decodeString),
    );
  }
}
