// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'indexing_configuration_thing_indexing_configuration_custom_field.dart';
import 'indexing_configuration_thing_indexing_configuration_filter.dart';
import 'indexing_configuration_thing_indexing_configuration_managed_field.dart';

class const IndexingConfigurationThingIndexingConfiguration({
  /// Contains custom field names and their data type. See below.
  final pulumi.Input<
    List<IndexingConfigurationThingIndexingConfigurationCustomField>?
  >?
  customFields,

  /// Device Defender indexing mode. Valid values: `VIOLATIONS`, `OFF`. Default: `OFF`.
  final pulumi.Input<String?>? deviceDefenderIndexingMode,

  /// Required if `namedShadowIndexingMode` is `ON`. Enables to add named shadows filtered by `filter` to fleet indexing configuration.
  final pulumi.Input<IndexingConfigurationThingIndexingConfigurationFilter?>?
  filter,

  /// Contains fields that are indexed and whose types are already known by the Fleet Indexing service. See below.
  final pulumi.Input<
    List<IndexingConfigurationThingIndexingConfigurationManagedField>?
  >?
  managedFields,

  /// [Named shadow](https://docs.aws.amazon.com/iot/latest/developerguide/iot-device-shadows.html) indexing mode. Valid values: `ON`, `OFF`. Default: `OFF`.
  final pulumi.Input<String?>? namedShadowIndexingMode,

  /// Thing connectivity indexing mode. Valid values: `STATUS`, `OFF`. Default: `OFF`.
  final pulumi.Input<String?>? thingConnectivityIndexingMode,

  /// Thing indexing mode. Valid values: `REGISTRY`, `REGISTRY_AND_SHADOW`, `OFF`.
  required final pulumi.Input<String> thingIndexingMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<IndexingConfigurationThingIndexingConfigurationCustomField>,
            List<Map<String, dynamic>>
          >(
            customFields,
            (value) =>
                pulumi.Input.encodeList<
                  IndexingConfigurationThingIndexingConfigurationCustomField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deviceDefenderIndexingMode': ?deviceDefenderIndexingMode,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            IndexingConfigurationThingIndexingConfigurationFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'managedFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<IndexingConfigurationThingIndexingConfigurationManagedField>,
            List<Map<String, dynamic>>
          >(
            managedFields,
            (value) =>
                pulumi.Input.encodeList<
                  IndexingConfigurationThingIndexingConfigurationManagedField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'namedShadowIndexingMode': ?namedShadowIndexingMode,
      'thingConnectivityIndexingMode': ?thingConnectivityIndexingMode,
      'thingIndexingMode': thingIndexingMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customFields: pulumi.decodeOptionalInput(
        map['customFields'],
        (value) => pulumi.decodeObjectList(
          value,
          IndexingConfigurationThingIndexingConfigurationCustomField.fromMap,
        ),
      ),
      deviceDefenderIndexingMode: pulumi.decodeOptionalInput(
        map['deviceDefenderIndexingMode'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        IndexingConfigurationThingIndexingConfigurationFilter.fromMap,
      ),
      managedFields: pulumi.decodeOptionalInput(
        map['managedFields'],
        (value) => pulumi.decodeObjectList(
          value,
          IndexingConfigurationThingIndexingConfigurationManagedField.fromMap,
        ),
      ),
      namedShadowIndexingMode: pulumi.decodeOptionalInput(
        map['namedShadowIndexingMode'],
        pulumi.decodeString,
      ),
      thingConnectivityIndexingMode: pulumi.decodeOptionalInput(
        map['thingConnectivityIndexingMode'],
        pulumi.decodeString,
      ),
      thingIndexingMode: pulumi.decodeInput(
        map['thingIndexingMode'],
        pulumi.decodeString,
      ),
    );
  }
}
