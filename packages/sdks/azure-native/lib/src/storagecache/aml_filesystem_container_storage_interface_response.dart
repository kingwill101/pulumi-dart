// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AML file system container storage interface information
class const AmlFilesystemContainerStorageInterfaceResponse({
  /// Recommended AKS Persistent Volume for the CSI driver, in Base64 encoded YAML
  required final pulumi.Input<String> persistentVolume,

  /// Recommended AKS Persistent Volume Claim for the CSI driver, in Base64 encoded YAML
  required final pulumi.Input<String> persistentVolumeClaim,

  /// Recommended AKS Storage Class for the CSI driver, in Base64 encoded YAML
  required final pulumi.Input<String> storageClass,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'persistentVolume': persistentVolume,
      'persistentVolumeClaim': persistentVolumeClaim,
      'storageClass': storageClass,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      persistentVolume: pulumi.decodeInput(
        map['persistentVolume'],
        pulumi.decodeString,
      ),
      persistentVolumeClaim: pulumi.decodeInput(
        map['persistentVolumeClaim'],
        pulumi.decodeString,
      ),
      storageClass: pulumi.decodeInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
    );
  }
}
