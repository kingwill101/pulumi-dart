// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_big_query_options_response.dart';
import 'google_privacy_dlp_v2_cloud_storage_options_response.dart';
import 'google_privacy_dlp_v2_datastore_options_response.dart';
import 'google_privacy_dlp_v2_hybrid_options_response.dart';
import 'google_privacy_dlp_v2_timespan_config_response.dart';

/// Shared message indicating Cloud storage type.
class const GooglePrivacyDlpV2StorageConfigResponse({
  /// BigQuery options.
  required final pulumi.Input<GooglePrivacyDlpV2BigQueryOptionsResponse>
  bigQueryOptions,

  /// Cloud Storage options.
  required final pulumi.Input<GooglePrivacyDlpV2CloudStorageOptionsResponse>
  cloudStorageOptions,

  /// Google Cloud Datastore options.
  required final pulumi.Input<GooglePrivacyDlpV2DatastoreOptionsResponse>
  datastoreOptions,

  /// Hybrid inspection options.
  required final pulumi.Input<GooglePrivacyDlpV2HybridOptionsResponse>
  hybridOptions,
  required final pulumi.Input<GooglePrivacyDlpV2TimespanConfigResponse>
  timespanConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigQueryOptions':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2BigQueryOptionsResponse,
            Map<String, dynamic>
          >(bigQueryOptions, (value) => value.toMap()),
      'cloudStorageOptions':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2CloudStorageOptionsResponse,
            Map<String, dynamic>
          >(cloudStorageOptions, (value) => value.toMap()),
      'datastoreOptions':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2DatastoreOptionsResponse,
            Map<String, dynamic>
          >(datastoreOptions, (value) => value.toMap()),
      'hybridOptions':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2HybridOptionsResponse,
            Map<String, dynamic>
          >(hybridOptions, (value) => value.toMap()),
      'timespanConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2TimespanConfigResponse,
            Map<String, dynamic>
          >(timespanConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigQueryOptions: pulumi.decodeObjectInput(
        map['bigQueryOptions'],
        GooglePrivacyDlpV2BigQueryOptionsResponse.fromMap,
      ),
      cloudStorageOptions: pulumi.decodeObjectInput(
        map['cloudStorageOptions'],
        GooglePrivacyDlpV2CloudStorageOptionsResponse.fromMap,
      ),
      datastoreOptions: pulumi.decodeObjectInput(
        map['datastoreOptions'],
        GooglePrivacyDlpV2DatastoreOptionsResponse.fromMap,
      ),
      hybridOptions: pulumi.decodeObjectInput(
        map['hybridOptions'],
        GooglePrivacyDlpV2HybridOptionsResponse.fromMap,
      ),
      timespanConfig: pulumi.decodeObjectInput(
        map['timespanConfig'],
        GooglePrivacyDlpV2TimespanConfigResponse.fromMap,
      ),
    );
  }
}
