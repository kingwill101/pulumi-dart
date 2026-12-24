// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_cache_lustre_configuration_log_configuration.dart';
import 'file_cache_lustre_configuration_metadata_configuration.dart';

class const FileCacheLustreConfiguration({
  /// Cache deployment type. The only supported value is `CACHE_1`.
  required final pulumi.Input<String> deploymentType,

  /// Configuration for Lustre logging used to write the enabled logging events for the cache. See `logConfiguration` Block below.
  final pulumi.Input<List<FileCacheLustreConfigurationLogConfiguration>?>?
  logConfigurations,

  /// Configuration for a Lustre MDT (Metadata Target) storage volume. See `metadataConfiguration` Block below.
  required final pulumi.Input<
    List<FileCacheLustreConfigurationMetadataConfiguration>
  >
  metadataConfigurations,

  /// Mount name of the cache.
  final pulumi.Input<String?>? mountName,

  /// Throughput provisioned for each 1 tebibyte (TiB) of cache storage capacity, in MB/s/TiB. The only supported value is `1000`.
  required final pulumi.Input<int> perUnitStorageThroughput,

  /// Recurring weekly time to start maintenance, in the format `D:HH:MM`. `D` is the day of the week, where `1` represents Monday and `7` represents Sunday. `HH` is the zero-padded hour of the day (0-23), and `MM` is the zero-padded minute of the hour. See the [ISO week date](https://en.wikipedia.org/wiki/ISO_week_date) for more information.
  final pulumi.Input<String?>? weeklyMaintenanceStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentType': deploymentType,
      'logConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<FileCacheLustreConfigurationLogConfiguration>,
            List<Map<String, dynamic>>
          >(
            logConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  FileCacheLustreConfigurationLogConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metadataConfigurations':
          pulumi.Input.mapInputValue<
            List<FileCacheLustreConfigurationMetadataConfiguration>,
            List<Map<String, dynamic>>
          >(
            metadataConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  FileCacheLustreConfigurationMetadataConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mountName': ?mountName,
      'perUnitStorageThroughput': perUnitStorageThroughput,
      'weeklyMaintenanceStartTime': ?weeklyMaintenanceStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentType: pulumi.decodeInput(
        map['deploymentType'],
        pulumi.decodeString,
      ),
      logConfigurations: pulumi.decodeOptionalInput(
        map['logConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          FileCacheLustreConfigurationLogConfiguration.fromMap,
        ),
      ),
      metadataConfigurations: pulumi.decodeInput(
        map['metadataConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          FileCacheLustreConfigurationMetadataConfiguration.fromMap,
        ),
      ),
      mountName: pulumi.decodeOptionalInput(
        map['mountName'],
        pulumi.decodeString,
      ),
      perUnitStorageThroughput: pulumi.decodeInput(
        map['perUnitStorageThroughput'],
        pulumi.decodeInt,
      ),
      weeklyMaintenanceStartTime: pulumi.decodeOptionalInput(
        map['weeklyMaintenanceStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
