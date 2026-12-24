// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AzureFile represents an Azure File Service mount on the host and bind mount to the pod.
class const AzureFilePersistentVolumeSourcePatch({
  /// readOnly defaults to false (read/write). ReadOnly here will force the ReadOnly setting in VolumeMounts.
  final pulumi.Input<bool?>? readOnly,

  /// secretName is the name of secret that contains Azure Storage Account Name and Key
  final pulumi.Input<String?>? secretName,

  /// secretNamespace is the namespace of the secret that contains Azure Storage Account Name and Key default is the same as the Pod
  final pulumi.Input<String?>? secretNamespace,

  /// shareName is the azure Share Name
  final pulumi.Input<String?>? shareName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'readOnly': ?readOnly,
      'secretName': ?secretName,
      'secretNamespace': ?secretNamespace,
      'shareName': ?shareName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      secretName: pulumi.decodeOptionalInput(
        map['secretName'],
        pulumi.decodeString,
      ),
      secretNamespace: pulumi.decodeOptionalInput(
        map['secretNamespace'],
        pulumi.decodeString,
      ),
      shareName: pulumi.decodeOptionalInput(
        map['shareName'],
        pulumi.decodeString,
      ),
    );
  }
}
