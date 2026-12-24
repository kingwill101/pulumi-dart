// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAppTemplateVolume({
  /// Mount options used while mounting the AzureFile.
  required final pulumi.Input<String> mountOptions,

  /// The name of the Container App.
  required final pulumi.Input<String> name,

  /// The name of the `AzureFile` storage.
  required final pulumi.Input<String> storageName,

  /// The type of storage volume.
  required final pulumi.Input<String> storageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mountOptions': mountOptions,
      'name': name,
      'storageName': storageName,
      'storageType': storageType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountOptions: pulumi.decodeInput(
        map['mountOptions'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      storageName: pulumi.decodeInput(map['storageName'], pulumi.decodeString),
      storageType: pulumi.decodeInput(map['storageType'], pulumi.decodeString),
    );
  }
}
