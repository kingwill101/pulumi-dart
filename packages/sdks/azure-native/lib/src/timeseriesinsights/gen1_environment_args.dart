// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku.dart';
import 'time_series_id_property.dart';

/// {@template pulumi_timeseriesinsights_gen1_environment_args_doc}
/// The set of arguments for Gen1Environment.
/// {@endtemplate}
/// {@macro pulumi_timeseriesinsights_gen1_environment_args_doc}
class const Gen1EnvironmentArgs({
  /// ISO8601 timespan specifying the minimum number of days the environment's events will be available for query.
  required final pulumi.Input<String> dataRetentionTime,

  /// Name of the environment
  final pulumi.Input<String?>? environmentName,

  /// The kind of the environment.
  /// Expected value is 'Gen1'.
  required final pulumi.Input<String> kind,

  /// The location of the resource.
  final pulumi.Input<String?>? location,

  /// The list of event properties which will be used to partition data in the environment. Currently, only a single partition key property is supported.
  final pulumi.Input<List<TimeSeriesIdProperty>?>? partitionKeyProperties,

  /// Name of an Azure Resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The sku determines the type of environment, either Gen1 (S1 or S2) or Gen2 (L1). For Gen1 environments the sku determines the capacity of the environment, the ingress rate, and the billing rate.
  required final pulumi.Input<Sku> sku,

  /// The behavior the Time Series Insights service should take when the environment's capacity has been exceeded. If "PauseIngress" is specified, new events will not be read from the event source. If "PurgeOldData" is specified, new events will continue to be read and old events will be deleted from the environment. The default behavior is PurgeOldData.
  final pulumi.Input<dynamic>? storageLimitExceededBehavior,

  /// Key-value pairs of additional properties for the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataRetentionTime': dataRetentionTime,
      'environmentName': ?environmentName,
      'kind': kind,
      'location': ?location,
      'partitionKeyProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<TimeSeriesIdProperty>,
            List<Map<String, dynamic>>
          >(
            partitionKeyProperties,
            (value) =>
                pulumi.Input.encodeList<
                  TimeSeriesIdProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'sku': pulumi.Input.mapInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'storageLimitExceededBehavior': ?storageLimitExceededBehavior,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataRetentionTime: pulumi.decodeInput(
        map['dataRetentionTime'],
        pulumi.decodeString,
      ),
      environmentName: pulumi.decodeOptionalInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      partitionKeyProperties: pulumi.decodeOptionalInput(
        map['partitionKeyProperties'],
        (value) => pulumi.decodeObjectList(value, TimeSeriesIdProperty.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], Sku.fromMap),
      storageLimitExceededBehavior: pulumi.decodeOptionalInput(
        map['storageLimitExceededBehavior'],
        (value) => value,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
