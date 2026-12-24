// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_storage_box_access_settings.dart';
import 'get_storage_box_snapshot_plan.dart';

/// Result data returned by getStorageBox.
class const GetStorageBoxResult({
  /// Access settings of the Storage Box.
  final GetStorageBoxAccessSettings? accessSettings,

  /// Whether delete protection is enabled.
  final bool? deleteProtection,

  /// ID of the Storage Box.
  final int? id,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final Map<String, String>? labels,

  /// Name of the Location.
  final String? location,

  /// Name of the Storage Box.
  final String? name,

  /// FQDN of the Storage Box.
  final String? server,

  /// Details of the active snapshot plan.
  final GetStorageBoxSnapshotPlan? snapshotPlan,

  /// Name of the Storage Box Type.
  final String? storageBoxType,

  /// Host system of the Storage Box.
  final String? system,

  /// Primary username of the Storage Box.
  final String? username,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/hetzner#label-selector).
  final String? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessSettings': ?accessSettings?.toMap(),
      'deleteProtection': ?deleteProtection,
      'id': ?id,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'server': ?server,
      'snapshotPlan': ?snapshotPlan?.toMap(),
      'storageBoxType': ?storageBoxType,
      'system': ?system,
      'username': ?username,
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessSettings: pulumi.decodeNullableObject(
        map['accessSettings'],
        GetStorageBoxAccessSettings.fromMap,
      ),
      deleteProtection: pulumi.decodeOptional(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      server: pulumi.decodeOptional(map['server'], pulumi.decodeString),
      snapshotPlan: pulumi.decodeNullableObject(
        map['snapshotPlan'],
        GetStorageBoxSnapshotPlan.fromMap,
      ),
      storageBoxType: pulumi.decodeOptional(
        map['storageBoxType'],
        pulumi.decodeString,
      ),
      system: pulumi.decodeOptional(map['system'], pulumi.decodeString),
      username: pulumi.decodeOptional(map['username'], pulumi.decodeString),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
