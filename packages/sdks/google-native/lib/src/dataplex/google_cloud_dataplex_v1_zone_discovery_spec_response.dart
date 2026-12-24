// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_zone_discovery_spec_csv_options_response.dart';
import 'google_cloud_dataplex_v1_zone_discovery_spec_json_options_response.dart';

/// Settings to manage the metadata discovery and publishing in a zone.
class const GoogleCloudDataplexV1ZoneDiscoverySpecResponse({
  /// Optional. Configuration for CSV data.
  required final pulumi.Input<
    GoogleCloudDataplexV1ZoneDiscoverySpecCsvOptionsResponse
  >
  csvOptions,

  /// Whether discovery is enabled.
  required final pulumi.Input<bool> enabled,

  /// Optional. The list of patterns to apply for selecting data to exclude during discovery. For Cloud Storage bucket assets, these are interpreted as glob patterns used to match object names. For BigQuery dataset assets, these are interpreted as patterns to match table names.
  required final pulumi.Input<List<String>> excludePatterns,

  /// Optional. The list of patterns to apply for selecting data to include during discovery if only a subset of the data should considered. For Cloud Storage bucket assets, these are interpreted as glob patterns used to match object names. For BigQuery dataset assets, these are interpreted as patterns to match table names.
  required final pulumi.Input<List<String>> includePatterns,

  /// Optional. Configuration for Json data.
  required final pulumi.Input<
    GoogleCloudDataplexV1ZoneDiscoverySpecJsonOptionsResponse
  >
  jsonOptions,

  /// Optional. Cron schedule (https://en.wikipedia.org/wiki/Cron) for running discovery periodically. Successive discovery runs must be scheduled at least 60 minutes apart. The default value is to run discovery every 60 minutes. To explicitly set a timezone to the cron tab, apply a prefix in the cron tab: "CRON_TZ=${IANA_TIME_ZONE}" or TZ=${IANA_TIME_ZONE}". The ${IANA_TIME_ZONE} may only be a valid string from IANA time zone database. For example, CRON_TZ=America/New_York 1 * * * *, or TZ=America/New_York 1 * * * *.
  required final pulumi.Input<String> schedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'csvOptions':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1ZoneDiscoverySpecCsvOptionsResponse,
            Map<String, dynamic>
          >(csvOptions, (value) => value.toMap()),
      'enabled': enabled,
      'excludePatterns': excludePatterns,
      'includePatterns': includePatterns,
      'jsonOptions':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1ZoneDiscoverySpecJsonOptionsResponse,
            Map<String, dynamic>
          >(jsonOptions, (value) => value.toMap()),
      'schedule': schedule,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      csvOptions: pulumi.decodeObjectInput(
        map['csvOptions'],
        GoogleCloudDataplexV1ZoneDiscoverySpecCsvOptionsResponse.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      excludePatterns: pulumi.decodeInput(
        map['excludePatterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includePatterns: pulumi.decodeInput(
        map['includePatterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      jsonOptions: pulumi.decodeObjectInput(
        map['jsonOptions'],
        GoogleCloudDataplexV1ZoneDiscoverySpecJsonOptionsResponse.fromMap,
      ),
      schedule: pulumi.decodeInput(map['schedule'], pulumi.decodeString),
    );
  }
}
