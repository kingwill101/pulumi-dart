// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_create_source.dart';

/// {@template pulumi_elasticsan_volume_volume_args_doc}
/// The set of arguments for Volume.
/// {@endtemplate}
/// {@macro pulumi_elasticsan_volume_volume_args_doc}
class const VolumeArgs({
  /// A `createSource` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<VolumeCreateSource?>? createSource,

  /// Specifies the name of this Elastic SAN Volume. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the size of the Elastic SAN Volume in GiB. The size should be within the remaining capacity of the parent Elastic SAN. Possible values are between `1` and `65536` (16 TiB).
  ///
  /// &gt; **Note:** The size can only be increased. If `createSource` is specified, then the size must be equal to or greater than the source's size.
  required final pulumi.Input<int> sizeInGib,

  /// Specifies the Volume Group ID within which this Elastic SAN Volume should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> volumeGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createSource':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeCreateSource,
            Map<String, dynamic>
          >(createSource, (value) => value.toMap()),
      'name': ?name,
      'sizeInGib': sizeInGib,
      'volumeGroupId': volumeGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createSource: pulumi.decodeOptionalObjectInput(
        map['createSource'],
        VolumeCreateSource.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sizeInGib: pulumi.decodeInput(map['sizeInGib'], pulumi.decodeInt),
      volumeGroupId: pulumi.decodeInput(
        map['volumeGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
