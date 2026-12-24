// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_asset_discovery_spec_csv_options.dart';
import 'google_cloud_dataplex_v1_asset_discovery_spec_json_options.dart';

/// Settings to manage the metadata discovery and publishing for an asset.
class const GoogleCloudDataplexV1AssetDiscoverySpec({
  /// Optional. Configuration for CSV data.
  final pulumi.Input<GoogleCloudDataplexV1AssetDiscoverySpecCsvOptions?>?
  csvOptions,

  /// Optional. Whether discovery is enabled.
  final pulumi.Input<bool?>? enabled,

  /// Optional. The list of patterns to apply for selecting data to exclude during discovery. For Cloud Storage bucket assets, these are interpreted as glob patterns used to match object names. For BigQuery dataset assets, these are interpreted as patterns to match table names.
  final pulumi.Input<List<String>?>? excludePatterns,

  /// Optional. The list of patterns to apply for selecting data to include during discovery if only a subset of the data should considered. For Cloud Storage bucket assets, these are interpreted as glob patterns used to match object names. For BigQuery dataset assets, these are interpreted as patterns to match table names.
  final pulumi.Input<List<String>?>? includePatterns,

  /// Optional. Configuration for Json data.
  final pulumi.Input<GoogleCloudDataplexV1AssetDiscoverySpecJsonOptions?>?
  jsonOptions,

  /// Optional. Cron schedule (https://en.wikipedia.org/wiki/Cron) for running discovery periodically. Successive discovery runs must be scheduled at least 60 minutes apart. The default value is to run discovery every 60 minutes. To explicitly set a timezone to the cron tab, apply a prefix in the cron tab: "CRON_TZ=${IANA_TIME_ZONE}" or TZ=${IANA_TIME_ZONE}". The ${IANA_TIME_ZONE} may only be a valid string from IANA time zone database. For example, CRON_TZ=America/New_York 1 * * * *, or TZ=America/New_York 1 * * * *.
  final pulumi.Input<String?>? schedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'csvOptions':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1AssetDiscoverySpecCsvOptions,
            Map<String, dynamic>
          >(csvOptions, (value) => value.toMap()),
      'enabled': ?enabled,
      'excludePatterns': ?excludePatterns,
      'includePatterns': ?includePatterns,
      'jsonOptions':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1AssetDiscoverySpecJsonOptions,
            Map<String, dynamic>
          >(jsonOptions, (value) => value.toMap()),
      'schedule': ?schedule,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      csvOptions: pulumi.decodeOptionalObjectInput(
        map['csvOptions'],
        GoogleCloudDataplexV1AssetDiscoverySpecCsvOptions.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      excludePatterns: pulumi.decodeOptionalInput(
        map['excludePatterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includePatterns: pulumi.decodeOptionalInput(
        map['includePatterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      jsonOptions: pulumi.decodeOptionalObjectInput(
        map['jsonOptions'],
        GoogleCloudDataplexV1AssetDiscoverySpecJsonOptions.fromMap,
      ),
      schedule: pulumi.decodeOptionalInput(
        map['schedule'],
        pulumi.decodeString,
      ),
    );
  }
}
