// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_entity_compatibility_status_compatibility_response.dart';

/// Provides compatibility information for various metadata stores.
class const GoogleCloudDataplexV1EntityCompatibilityStatusResponse({
  /// Whether this entity is compatible with BigQuery.
  required final pulumi.Input<
    GoogleCloudDataplexV1EntityCompatibilityStatusCompatibilityResponse
  >
  bigquery,

  /// Whether this entity is compatible with Hive Metastore.
  required final pulumi.Input<
    GoogleCloudDataplexV1EntityCompatibilityStatusCompatibilityResponse
  >
  hiveMetastore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigquery':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1EntityCompatibilityStatusCompatibilityResponse,
            Map<String, dynamic>
          >(bigquery, (value) => value.toMap()),
      'hiveMetastore':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1EntityCompatibilityStatusCompatibilityResponse,
            Map<String, dynamic>
          >(hiveMetastore, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigquery: pulumi.decodeObjectInput(
        map['bigquery'],
        GoogleCloudDataplexV1EntityCompatibilityStatusCompatibilityResponse
            .fromMap,
      ),
      hiveMetastore: pulumi.decodeObjectInput(
        map['hiveMetastore'],
        GoogleCloudDataplexV1EntityCompatibilityStatusCompatibilityResponse
            .fromMap,
      ),
    );
  }
}
