// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_status_response.dart';
import 'sku_response.dart';
import 'time_series_id_property_response.dart';

/// Result data returned by getGen1Environment.
class const GetGen1EnvironmentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The time the resource was created.
  final String? creationTime,

  /// The fully qualified domain name used to access the environment data, e.g. to query the environment's events or upload reference data for the environment.
  final String? dataAccessFqdn,

  /// An id used to access the environment data, e.g. to query the environment's events or upload reference data for the environment.
  final String? dataAccessId,

  /// ISO8601 timespan specifying the minimum number of days the environment's events will be available for query.
  final String? dataRetentionTime,

  /// Resource Id
  final String? id,

  /// The kind of the environment.
  /// Expected value is 'Gen1'.
  final String? kind,

  /// Resource location
  final String? location,

  /// Resource name
  final String? name,

  /// The list of event properties which will be used to partition data in the environment. Currently, only a single partition key property is supported.
  final List<TimeSeriesIdPropertyResponse>? partitionKeyProperties,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// The sku determines the type of environment, either Gen1 (S1 or S2) or Gen2 (L1). For Gen1 environments the sku determines the capacity of the environment, the ingress rate, and the billing rate.
  final SkuResponse? sku,

  /// An object that represents the status of the environment, and its internal state in the Time Series Insights service.
  final EnvironmentStatusResponse? status,

  /// The behavior the Time Series Insights service should take when the environment's capacity has been exceeded. If "PauseIngress" is specified, new events will not be read from the event source. If "PurgeOldData" is specified, new events will continue to be read and old events will be deleted from the environment. The default behavior is PurgeOldData.
  final String? storageLimitExceededBehavior,

  /// Resource tags
  final Map<String, String>? tags,

  /// Resource type
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'creationTime': ?creationTime,
      'dataAccessFqdn': ?dataAccessFqdn,
      'dataAccessId': ?dataAccessId,
      'dataRetentionTime': ?dataRetentionTime,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'partitionKeyProperties': ?switch (partitionKeyProperties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            TimeSeriesIdPropertyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'sku': ?sku?.toMap(),
      'status': ?status?.toMap(),
      'storageLimitExceededBehavior': ?storageLimitExceededBehavior,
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
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      dataAccessFqdn: pulumi.decodeOptional(
        map['dataAccessFqdn'],
        pulumi.decodeString,
      ),
      dataAccessId: pulumi.decodeOptional(
        map['dataAccessId'],
        pulumi.decodeString,
      ),
      dataRetentionTime: pulumi.decodeOptional(
        map['dataRetentionTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partitionKeyProperties: pulumi.decodeOptional(
        map['partitionKeyProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          TimeSeriesIdPropertyResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      status: pulumi.decodeNullableObject(
        map['status'],
        EnvironmentStatusResponse.fromMap,
      ),
      storageLimitExceededBehavior: pulumi.decodeOptional(
        map['storageLimitExceededBehavior'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
