// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeBackingStorePermissions({
  /// Sets the group ownership for the backing store permissions of the volume.
  final pulumi.Input<String?>? group,

  /// Configures the label associated with the backing store permissions.
  final pulumi.Input<String?>? label,

  /// Specifies the mode (file permissions) for the backing store of the volume.
  final pulumi.Input<String?>? mode,

  /// Defines the owner of the backing store permissions for the volume.
  final pulumi.Input<String?>? owner,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'group': ?group,
      'label': ?label,
      'mode': ?mode,
      'owner': ?owner,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      group: pulumi.decodeOptionalInput(map['group'], pulumi.decodeString),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
    );
  }
}
