// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AzureFile represents an Azure File Service mount on the host and bind mount to the pod.
class const AzureFilePersistentVolumeSource({
  /// readOnly defaults to false (read/write). ReadOnly here will force the ReadOnly setting in VolumeMounts.
  final pulumi.Input<bool?>? readOnly,

  /// secretName is the name of secret that contains Azure Storage Account Name and Key
  required final pulumi.Input<String> secretName,

  /// secretNamespace is the namespace of the secret that contains Azure Storage Account Name and Key default is the same as the Pod
  final pulumi.Input<String?>? secretNamespace,

  /// shareName is the azure Share Name
  required final pulumi.Input<String> shareName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'readOnly': ?readOnly,
      'secretName': secretName,
      'secretNamespace': ?secretNamespace,
      'shareName': shareName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      secretName: pulumi.decodeInput(map['secretName'], pulumi.decodeString),
      secretNamespace: pulumi.decodeOptionalInput(
        map['secretNamespace'],
        pulumi.decodeString,
      ),
      shareName: pulumi.decodeInput(map['shareName'], pulumi.decodeString),
    );
  }
}
