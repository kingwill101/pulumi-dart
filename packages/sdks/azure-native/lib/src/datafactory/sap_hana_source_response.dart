// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sap_hana_partition_settings_response.dart';

/// A copy activity source for SAP HANA source.
class const SapHanaSourceResponse({
  /// Specifies the additional columns to be added to source data. Type: array of objects(AdditionalColumns) (or Expression with resultType array of objects).
  final pulumi.Input<dynamic>? additionalColumns,

  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// The maximum concurrent connection count for the source data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// The packet size of data read from SAP HANA. Type: integer(or Expression with resultType integer).
  final pulumi.Input<dynamic>? packetSize,

  /// The partition mechanism that will be used for SAP HANA read in parallel. Possible values include: "None", "PhysicalPartitionsOfTable", "SapHanaDynamicRange".
  final pulumi.Input<dynamic>? partitionOption,

  /// The settings that will be leveraged for SAP HANA source partitioning.
  final pulumi.Input<SapHanaPartitionSettingsResponse?>? partitionSettings,

  /// SAP HANA Sql query. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? query,

  /// Query timeout. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? queryTimeout,

  /// Source retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sourceRetryCount,

  /// Source retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sourceRetryWait,

  /// Copy source type.
  /// Expected value is 'SapHanaSource'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalColumns': ?additionalColumns,
      'disableMetricsCollection': ?disableMetricsCollection,
      'maxConcurrentConnections': ?maxConcurrentConnections,
      'packetSize': ?packetSize,
      'partitionOption': ?partitionOption,
      'partitionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SapHanaPartitionSettingsResponse,
            Map<String, dynamic>
          >(partitionSettings, (value) => value.toMap()),
      'query': ?query,
      'queryTimeout': ?queryTimeout,
      'sourceRetryCount': ?sourceRetryCount,
      'sourceRetryWait': ?sourceRetryWait,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalColumns: pulumi.decodeOptionalInput(
        map['additionalColumns'],
        (value) => value,
      ),
      disableMetricsCollection: pulumi.decodeOptionalInput(
        map['disableMetricsCollection'],
        (value) => value,
      ),
      maxConcurrentConnections: pulumi.decodeOptionalInput(
        map['maxConcurrentConnections'],
        (value) => value,
      ),
      packetSize: pulumi.decodeOptionalInput(
        map['packetSize'],
        (value) => value,
      ),
      partitionOption: pulumi.decodeOptionalInput(
        map['partitionOption'],
        (value) => value,
      ),
      partitionSettings: pulumi.decodeOptionalObjectInput(
        map['partitionSettings'],
        SapHanaPartitionSettingsResponse.fromMap,
      ),
      query: pulumi.decodeOptionalInput(map['query'], (value) => value),
      queryTimeout: pulumi.decodeOptionalInput(
        map['queryTimeout'],
        (value) => value,
      ),
      sourceRetryCount: pulumi.decodeOptionalInput(
        map['sourceRetryCount'],
        (value) => value,
      ),
      sourceRetryWait: pulumi.decodeOptionalInput(
        map['sourceRetryWait'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
