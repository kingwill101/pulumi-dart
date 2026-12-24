// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_volumes_volume.dart';

/// Result data returned by getVolumes.
class const GetVolumesResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// (list) List of all matching volumes. See `data.hcloud_volume` for schema.
  final List<GetVolumesVolume>? volumes,
  final String? withSelector,
  final List<String>? withStatuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'volumes': ?switch (volumes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVolumesVolume, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'withSelector': ?withSelector,
      'withStatuses': ?withStatuses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      volumes: pulumi.decodeOptional(
        map['volumes'],
        (value) => pulumi.decodeObjectList(value, GetVolumesVolume.fromMap),
      ),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
      withStatuses: pulumi.decodeOptional(
        map['withStatuses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
