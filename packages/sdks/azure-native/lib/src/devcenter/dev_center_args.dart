// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dev_center_project_catalog_settings.dart';
import 'encryption.dart';
import 'managed_service_identity.dart';

/// {@template pulumi_devcenter_dev_center_args_doc}
/// The set of arguments for DevCenter.
/// {@endtemplate}
/// {@macro pulumi_devcenter_dev_center_args_doc}
class const DevCenterArgs({
  /// The name of the devcenter.
  final pulumi.Input<String?>? devCenterName,

  /// The display name of the devcenter.
  final pulumi.Input<String?>? displayName,

  /// Encryption settings to be used for server-side encryption for proprietary content (such as catalogs, logs, customizations).
  final pulumi.Input<Encryption?>? encryption,

  /// Managed identity properties
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Dev Center settings to be used when associating a project with a catalog.
  final pulumi.Input<DevCenterProjectCatalogSettings?>? projectCatalogSettings,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devCenterName': ?devCenterName,
      'displayName': ?displayName,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<Encryption, Map<String, dynamic>>(
            encryption,
            (value) => value.toMap(),
          ),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'projectCatalogSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DevCenterProjectCatalogSettings,
            Map<String, dynamic>
          >(projectCatalogSettings, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devCenterName: pulumi.decodeOptionalInput(
        map['devCenterName'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        Encryption.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      projectCatalogSettings: pulumi.decodeOptionalObjectInput(
        map['projectCatalogSettings'],
        DevCenterProjectCatalogSettings.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
