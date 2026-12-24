// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'snapshot_settings_storage_location_location.dart';

class const SnapshotSettingsStorageLocation({
  /// When the policy is SPECIFIC_LOCATIONS, snapshots will be stored in the
  /// locations listed in this field. Keys are Cloud Storage bucket locations.
  /// Only one location can be specified.
  /// Structure is documented below.
  final pulumi.Input<List<SnapshotSettingsStorageLocationLocation>?>? locations,

  /// The chosen location policy
  /// Possible values are: `NEAREST_MULTI_REGION`, `LOCAL_REGION`, `SPECIFIC_LOCATIONS`.
  required final pulumi.Input<String> policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locations':
          ?pulumi.Input.mapOptionalInputValue<
            List<SnapshotSettingsStorageLocationLocation>,
            List<Map<String, dynamic>>
          >(
            locations,
            (value) =>
                pulumi.Input.encodeList<
                  SnapshotSettingsStorageLocationLocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policy': policy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeObjectList(
          value,
          SnapshotSettingsStorageLocationLocation.fromMap,
        ),
      ),
      policy: pulumi.decodeInput(map['policy'], pulumi.decodeString),
    );
  }
}
