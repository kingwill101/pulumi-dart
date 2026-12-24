// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes parameters for creating application-scoped volumes provided by Service Fabric Volume Disks
class const ApplicationScopedVolumeCreationParametersServiceFabricVolumeDiskResponse({
  /// User readable description of the volume.
  final pulumi.Input<String?>? description,

  /// Specifies the application-scoped volume kind.
  /// Expected value is 'ServiceFabricVolumeDisk'.
  required final pulumi.Input<String> kind,

  /// Volume size
  required final pulumi.Input<String> sizeDisk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'kind': kind,
      'sizeDisk': sizeDisk,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      sizeDisk: pulumi.decodeInput(map['sizeDisk'], pulumi.decodeString),
    );
  }
}
