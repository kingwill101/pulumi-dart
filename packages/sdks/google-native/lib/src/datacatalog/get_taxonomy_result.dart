// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_system_timestamps_response.dart';
import 'google_cloud_datacatalog_v1_taxonomy_service_response.dart';

/// Result data returned by getTaxonomy.
class const GetTaxonomyResult({
  /// Optional. A list of policy types that are activated for this taxonomy. If not set, defaults to an empty list.
  final List<String>? activatedPolicyTypes,

  /// Optional. Description of this taxonomy. If not set, defaults to empty. The description must contain only Unicode characters, tabs, newlines, carriage returns, and page breaks, and be at most 2000 bytes long when encoded in UTF-8.
  final String? description,

  /// User-defined name of this taxonomy. The name can't start or end with spaces, must contain only Unicode letters, numbers, underscores, dashes, and spaces, and be at most 200 bytes long when encoded in UTF-8. The taxonomy display name must be unique within an organization.
  final String? displayName,

  /// Resource name of this taxonomy in URL format. Note: Policy tag manager generates unique taxonomy IDs.
  final String? name,

  /// Number of policy tags in this taxonomy.
  final int? policyTagCount,

  /// Identity of the service which owns the Taxonomy. This field is only populated when the taxonomy is created by a Google Cloud service. Currently only 'DATAPLEX' is supported.
  final GoogleCloudDatacatalogV1TaxonomyServiceResponse? service,

  /// Creation and modification timestamps of this taxonomy.
  final GoogleCloudDatacatalogV1SystemTimestampsResponse? taxonomyTimestamps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activatedPolicyTypes': ?activatedPolicyTypes,
      'description': ?description,
      'displayName': ?displayName,
      'name': ?name,
      'policyTagCount': ?policyTagCount,
      'service': ?service?.toMap(),
      'taxonomyTimestamps': ?taxonomyTimestamps?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activatedPolicyTypes: pulumi.decodeOptional(
        map['activatedPolicyTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policyTagCount: pulumi.decodeOptional(
        map['policyTagCount'],
        pulumi.decodeInt,
      ),
      service: pulumi.decodeNullableObject(
        map['service'],
        GoogleCloudDatacatalogV1TaxonomyServiceResponse.fromMap,
      ),
      taxonomyTimestamps: pulumi.decodeNullableObject(
        map['taxonomyTimestamps'],
        GoogleCloudDatacatalogV1SystemTimestampsResponse.fromMap,
      ),
    );
  }
}
