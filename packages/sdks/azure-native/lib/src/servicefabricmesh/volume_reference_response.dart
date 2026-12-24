// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a reference to a volume resource.
class const VolumeReferenceResponse({
  /// The path within the container at which the volume should be mounted. Only valid path characters are allowed.
  required final pulumi.Input<String> destinationPath,

  /// Name of the volume being referenced.
  required final pulumi.Input<String> name,

  /// The flag indicating whether the volume is read only. Default is 'false'.
  final pulumi.Input<bool?>? readOnly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationPath': destinationPath,
      'name': name,
      'readOnly': ?readOnly,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationPath: pulumi.decodeInput(
        map['destinationPath'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
    );
  }
}
