// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spacecraft_link_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSpacecraft.
class const GetSpacecraftResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Immutable list of Spacecraft links.
  final List<SpacecraftLinkResponse>? links,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// NORAD ID of the spacecraft.
  final String? noradId,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Title line of the two-line element set (TLE).
  final String? titleLine,

  /// Line 1 of the two-line element set (TLE).
  final String? tleLine1,

  /// Line 2 of the two-line element set (TLE).
  final String? tleLine2,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'links': ?switch (links) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SpacecraftLinkResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'name': ?name,
      'noradId': ?noradId,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'titleLine': ?titleLine,
      'tleLine1': ?tleLine1,
      'tleLine2': ?tleLine2,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      links: pulumi.decodeOptional(
        map['links'],
        (value) =>
            pulumi.decodeObjectList(value, SpacecraftLinkResponse.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      noradId: pulumi.decodeOptional(map['noradId'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      titleLine: pulumi.decodeOptional(map['titleLine'], pulumi.decodeString),
      tleLine1: pulumi.decodeOptional(map['tleLine1'], pulumi.decodeString),
      tleLine2: pulumi.decodeOptional(map['tleLine2'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
