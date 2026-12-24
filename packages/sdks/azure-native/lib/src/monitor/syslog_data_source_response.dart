// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of which syslog data will be collected and how it will be collected.
/// Only collected from Linux machines.
class const SyslogDataSourceResponse({
  /// The list of facility names.
  final pulumi.Input<List<String>?>? facilityNames,

  /// The log levels to collect.
  final pulumi.Input<List<String>?>? logLevels,

  /// A friendly name for the data source.
  /// This name should be unique across all data sources (regardless of type) within the data collection rule.
  final pulumi.Input<String?>? name,

  /// List of streams that this data source will be sent to.
  /// A stream indicates what schema will be used for this data and usually what table in Log Analytics the data will be sent to.
  final pulumi.Input<List<String>?>? streams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'facilityNames': ?facilityNames,
      'logLevels': ?logLevels,
      'name': ?name,
      'streams': ?streams,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      facilityNames: pulumi.decodeOptionalInput(
        map['facilityNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logLevels: pulumi.decodeOptionalInput(
        map['logLevels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      streams: pulumi.decodeOptionalInput(
        map['streams'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
