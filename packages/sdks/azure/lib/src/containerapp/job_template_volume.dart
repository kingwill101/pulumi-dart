// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobTemplateVolume({
  /// Mount options used while mounting the AzureFile. Must be a comma-separated string e.g. `dir_mode=0751,file_mode=0751`.
  final pulumi.Input<String?>? mountOptions,

  /// The name of the volume.
  required final pulumi.Input<String> name,

  /// The name of the storage to use for the volume.
  final pulumi.Input<String?>? storageName,

  /// The type of storage to use for the volume. Possible values are `AzureFile`, `EmptyDir`, `NfsAzureFile` and `Secret`. Defaults to `EmptyDir`.
  final pulumi.Input<String?>? storageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mountOptions': ?mountOptions,
      'name': name,
      'storageName': ?storageName,
      'storageType': ?storageType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountOptions: pulumi.decodeOptionalInput(
        map['mountOptions'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      storageName: pulumi.decodeOptionalInput(
        map['storageName'],
        pulumi.decodeString,
      ),
      storageType: pulumi.decodeOptionalInput(
        map['storageType'],
        pulumi.decodeString,
      ),
    );
  }
}
