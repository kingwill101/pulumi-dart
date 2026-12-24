// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_status_response.dart';
import 'gen2_storage_configuration_output_response.dart';
import 'sku_response.dart';
import 'time_series_id_property_response.dart';
import 'warm_store_configuration_properties_response.dart';

/// Result data returned by getGen2Environment.
class const GetGen2EnvironmentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The time the resource was created.
  final String? creationTime,

  /// The fully qualified domain name used to access the environment data, e.g. to query the environment's events or upload reference data for the environment.
  final String? dataAccessFqdn,

  /// An id used to access the environment data, e.g. to query the environment's events or upload reference data for the environment.
  final String? dataAccessId,

  /// Resource Id
  final String? id,

  /// The kind of the environment.
  /// Expected value is 'Gen2'.
  final String? kind,

  /// Resource location
  final String? location,

  /// Resource name
  final String? name,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// The sku determines the type of environment, either Gen1 (S1 or S2) or Gen2 (L1). For Gen1 environments the sku determines the capacity of the environment, the ingress rate, and the billing rate.
  final SkuResponse? sku,

  /// An object that represents the status of the environment, and its internal state in the Time Series Insights service.
  final EnvironmentStatusResponse? status,

  /// The storage configuration provides the connection details that allows the Time Series Insights service to connect to the customer storage account that is used to store the environment's data.
  final Gen2StorageConfigurationOutputResponse? storageConfiguration,

  /// Resource tags
  final Map<String, String>? tags,

  /// The list of event properties which will be used to define the environment's time series id.
  final List<TimeSeriesIdPropertyResponse>? timeSeriesIdProperties,

  /// Resource type
  final String? type,

  /// The warm store configuration provides the details to create a warm store cache that will retain a copy of the environment's data available for faster query.
  final WarmStoreConfigurationPropertiesResponse? warmStoreConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'creationTime': ?creationTime,
      'dataAccessFqdn': ?dataAccessFqdn,
      'dataAccessId': ?dataAccessId,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'sku': ?sku?.toMap(),
      'status': ?status?.toMap(),
      'storageConfiguration': ?storageConfiguration?.toMap(),
      'tags': ?tags,
      'timeSeriesIdProperties': ?switch (timeSeriesIdProperties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            TimeSeriesIdPropertyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
      'warmStoreConfiguration': ?warmStoreConfiguration?.toMap(),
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      status: pulumi.decodeNullableObject(
        map['status'],
        EnvironmentStatusResponse.fromMap,
      ),
      storageConfiguration: pulumi.decodeNullableObject(
        map['storageConfiguration'],
        Gen2StorageConfigurationOutputResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeSeriesIdProperties: pulumi.decodeOptional(
        map['timeSeriesIdProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          TimeSeriesIdPropertyResponse.fromMap,
        ),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      warmStoreConfiguration: pulumi.decodeNullableObject(
        map['warmStoreConfiguration'],
        WarmStoreConfigurationPropertiesResponse.fromMap,
      ),
    );
  }
}
