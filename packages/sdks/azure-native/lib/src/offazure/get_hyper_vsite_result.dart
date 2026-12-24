// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'site_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getHyperVSite.
class const GetHyperVSiteResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// eTag for concurrency control.
  final String? eTag,

  /// Resource Id.
  final String? id,

  /// Azure location in which Sites is created.
  final String? location,

  /// Name of the Hyper-V site.
  final String? name,

  /// Nested properties of Hyper-V site.
  final SitePropertiesResponse? properties,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,
  final Map<String, String>? tags,

  /// Type of resource. Type = Microsoft.OffAzure/HyperVSites.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'eTag': ?eTag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'properties': ?properties?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      eTag: pulumi.decodeOptional(map['eTag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        SitePropertiesResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
