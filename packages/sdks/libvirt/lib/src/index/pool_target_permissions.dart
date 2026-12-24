// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PoolTargetPermissions({
  /// Sets the group ownership for the storage pool target permissions.
  final pulumi.Input<String?>? group,

  /// Configures the label associated with the target permissions for the storage pool.
  final pulumi.Input<String?>? label,

  /// Defines the mode (file permissions) for the storage pool target.
  final pulumi.Input<String?>? mode,

  /// Specifies the owner of the permissions for the storage pool target.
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
