// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';

/// {@template pulumi_workloads_sap_discovery_site_args_doc}
/// The set of arguments for SapDiscoverySite.
/// {@endtemplate}
/// {@macro pulumi_workloads_sap_discovery_site_args_doc}
class const SapDiscoverySiteArgs({
  /// The extended location definition.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The master site ID from Azure Migrate.
  final pulumi.Input<String?>? masterSiteId,

  /// The migrate project ID from Azure Migrate.
  final pulumi.Input<String?>? migrateProjectId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the discovery site resource for SAP Migration.
  final pulumi.Input<String?>? sapDiscoverySiteName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'location': ?location,
      'masterSiteId': ?masterSiteId,
      'migrateProjectId': ?migrateProjectId,
      'resourceGroupName': resourceGroupName,
      'sapDiscoverySiteName': ?sapDiscoverySiteName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      masterSiteId: pulumi.decodeOptionalInput(
        map['masterSiteId'],
        pulumi.decodeString,
      ),
      migrateProjectId: pulumi.decodeOptionalInput(
        map['migrateProjectId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sapDiscoverySiteName: pulumi.decodeOptionalInput(
        map['sapDiscoverySiteName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
