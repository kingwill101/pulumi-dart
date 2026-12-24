// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_create_source.dart';

/// Input properties used for looking up and filtering Volume resources.
class const VolumeState({
  /// A `createSource` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<VolumeCreateSource?>? createSource,

  /// Specifies the name of this Elastic SAN Volume. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the size of the Elastic SAN Volume in GiB. The size should be within the remaining capacity of the parent Elastic SAN. Possible values are between `1` and `65536` (16 TiB).
  ///
  /// &gt; **Note:** The size can only be increased. If `createSource` is specified, then the size must be equal to or greater than the source's size.
  final pulumi.Input<int?>? sizeInGib,

  /// The iSCSI Target IQN of the Elastic SAN Volume.
  final pulumi.Input<String?>? targetIqn,

  /// The iSCSI Target Portal Host Name of the Elastic SAN Volume.
  final pulumi.Input<String?>? targetPortalHostname,

  /// The iSCSI Target Portal Port of the Elastic SAN Volume.
  final pulumi.Input<int?>? targetPortalPort,

  /// Specifies the Volume Group ID within which this Elastic SAN Volume should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? volumeGroupId,

  /// The UUID of the Elastic SAN Volume.
  final pulumi.Input<String?>? volumeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createSource':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeCreateSource,
            Map<String, dynamic>
          >(createSource, (value) => value.toMap()),
      'name': ?name,
      'sizeInGib': ?sizeInGib,
      'targetIqn': ?targetIqn,
      'targetPortalHostname': ?targetPortalHostname,
      'targetPortalPort': ?targetPortalPort,
      'volumeGroupId': ?volumeGroupId,
      'volumeId': ?volumeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createSource: pulumi.decodeOptionalObjectInput(
        map['createSource'],
        VolumeCreateSource.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sizeInGib: pulumi.decodeOptionalInput(map['sizeInGib'], pulumi.decodeInt),
      targetIqn: pulumi.decodeOptionalInput(
        map['targetIqn'],
        pulumi.decodeString,
      ),
      targetPortalHostname: pulumi.decodeOptionalInput(
        map['targetPortalHostname'],
        pulumi.decodeString,
      ),
      targetPortalPort: pulumi.decodeOptionalInput(
        map['targetPortalPort'],
        pulumi.decodeInt,
      ),
      volumeGroupId: pulumi.decodeOptionalInput(
        map['volumeGroupId'],
        pulumi.decodeString,
      ),
      volumeId: pulumi.decodeOptionalInput(
        map['volumeId'],
        pulumi.decodeString,
      ),
    );
  }
}
