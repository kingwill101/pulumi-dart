// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_storage_boxes_storage_box_access_settings.dart';
import 'get_storage_boxes_storage_box_snapshot_plan.dart';

class const GetStorageBoxesStorageBox({
  /// Access settings of the Storage Box.
  required final pulumi.Input<GetStorageBoxesStorageBoxAccessSettings>
  accessSettings,

  /// Whether delete protection is enabled.
  required final pulumi.Input<bool> deleteProtection,

  /// ID of the Storage Box.
  required final pulumi.Input<int> id,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  required final pulumi.Input<Map<String, String>> labels,

  /// Name of the Location.
  required final pulumi.Input<String> location,

  /// Name of the Storage Box.
  required final pulumi.Input<String> name,

  /// FQDN of the Storage Box.
  required final pulumi.Input<String> server,

  /// Details of the active snapshot plan.
  required final pulumi.Input<GetStorageBoxesStorageBoxSnapshotPlan>
  snapshotPlan,

  /// Name of the Storage Box Type.
  required final pulumi.Input<String> storageBoxType,

  /// Host system of the Storage Box.
  required final pulumi.Input<String> system,

  /// Primary username of the Storage Box.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessSettings':
          pulumi.Input.mapInputValue<
            GetStorageBoxesStorageBoxAccessSettings,
            Map<String, dynamic>
          >(accessSettings, (value) => value.toMap()),
      'deleteProtection': deleteProtection,
      'id': id,
      'labels': labels,
      'location': location,
      'name': name,
      'server': server,
      'snapshotPlan':
          pulumi.Input.mapInputValue<
            GetStorageBoxesStorageBoxSnapshotPlan,
            Map<String, dynamic>
          >(snapshotPlan, (value) => value.toMap()),
      'storageBoxType': storageBoxType,
      'system': system,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessSettings: pulumi.decodeObjectInput(
        map['accessSettings'],
        GetStorageBoxesStorageBoxAccessSettings.fromMap,
      ),
      deleteProtection: pulumi.decodeInput(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      server: pulumi.decodeInput(map['server'], pulumi.decodeString),
      snapshotPlan: pulumi.decodeObjectInput(
        map['snapshotPlan'],
        GetStorageBoxesStorageBoxSnapshotPlan.fromMap,
      ),
      storageBoxType: pulumi.decodeInput(
        map['storageBoxType'],
        pulumi.decodeString,
      ),
      system: pulumi.decodeInput(map['system'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
