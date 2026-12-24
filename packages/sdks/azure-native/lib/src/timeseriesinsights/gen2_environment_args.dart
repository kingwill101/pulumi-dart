// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gen2_storage_configuration_input.dart';
import 'sku.dart';
import 'time_series_id_property.dart';
import 'warm_store_configuration_properties.dart';

/// {@template pulumi_timeseriesinsights_gen2_environment_args_doc}
/// The set of arguments for Gen2Environment.
/// {@endtemplate}
/// {@macro pulumi_timeseriesinsights_gen2_environment_args_doc}
class const Gen2EnvironmentArgs({
  /// Name of the environment
  final pulumi.Input<String?>? environmentName,

  /// The kind of the environment.
  /// Expected value is 'Gen2'.
  required final pulumi.Input<String> kind,

  /// The location of the resource.
  final pulumi.Input<String?>? location,

  /// Name of an Azure Resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The sku determines the type of environment, either Gen1 (S1 or S2) or Gen2 (L1). For Gen1 environments the sku determines the capacity of the environment, the ingress rate, and the billing rate.
  required final pulumi.Input<Sku> sku,

  /// The storage configuration provides the connection details that allows the Time Series Insights service to connect to the customer storage account that is used to store the environment's data.
  required final pulumi.Input<Gen2StorageConfigurationInput>
  storageConfiguration,

  /// Key-value pairs of additional properties for the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The list of event properties which will be used to define the environment's time series id.
  required final pulumi.Input<List<TimeSeriesIdProperty>>
  timeSeriesIdProperties,

  /// The warm store configuration provides the details to create a warm store cache that will retain a copy of the environment's data available for faster query.
  final pulumi.Input<WarmStoreConfigurationProperties?>? warmStoreConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentName': ?environmentName,
      'kind': kind,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'sku': pulumi.Input.mapInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'storageConfiguration':
          pulumi.Input.mapInputValue<
            Gen2StorageConfigurationInput,
            Map<String, dynamic>
          >(storageConfiguration, (value) => value.toMap()),
      'tags': ?tags,
      'timeSeriesIdProperties':
          pulumi.Input.mapInputValue<
            List<TimeSeriesIdProperty>,
            List<Map<String, dynamic>>
          >(
            timeSeriesIdProperties,
            (value) =>
                pulumi.Input.encodeList<
                  TimeSeriesIdProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'warmStoreConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            WarmStoreConfigurationProperties,
            Map<String, dynamic>
          >(warmStoreConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentName: pulumi.decodeOptionalInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], Sku.fromMap),
      storageConfiguration: pulumi.decodeObjectInput(
        map['storageConfiguration'],
        Gen2StorageConfigurationInput.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeSeriesIdProperties: pulumi.decodeInput(
        map['timeSeriesIdProperties'],
        (value) => pulumi.decodeObjectList(value, TimeSeriesIdProperty.fromMap),
      ),
      warmStoreConfiguration: pulumi.decodeOptionalObjectInput(
        map['warmStoreConfiguration'],
        WarmStoreConfigurationProperties.fromMap,
      ),
    );
  }
}
