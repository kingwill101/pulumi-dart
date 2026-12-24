// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'indexing_configuration_thing_group_indexing_configuration_custom_field.dart';
import 'indexing_configuration_thing_group_indexing_configuration_managed_field.dart';

class const IndexingConfigurationThingGroupIndexingConfiguration({
  /// A list of thing group fields to index. This list cannot contain any managed fields. See below.
  final pulumi.Input<
    List<IndexingConfigurationThingGroupIndexingConfigurationCustomField>?
  >?
  customFields,

  /// Contains fields that are indexed and whose types are already known by the Fleet Indexing service. See below.
  final pulumi.Input<
    List<IndexingConfigurationThingGroupIndexingConfigurationManagedField>?
  >?
  managedFields,

  /// Thing group indexing mode. Valid values: `OFF`, `ON`.
  required final pulumi.Input<String> thingGroupIndexingMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              IndexingConfigurationThingGroupIndexingConfigurationCustomField
            >,
            List<Map<String, dynamic>>
          >(
            customFields,
            (value) =>
                pulumi.Input.encodeList<
                  IndexingConfigurationThingGroupIndexingConfigurationCustomField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managedFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              IndexingConfigurationThingGroupIndexingConfigurationManagedField
            >,
            List<Map<String, dynamic>>
          >(
            managedFields,
            (value) =>
                pulumi.Input.encodeList<
                  IndexingConfigurationThingGroupIndexingConfigurationManagedField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'thingGroupIndexingMode': thingGroupIndexingMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customFields: pulumi.decodeOptionalInput(
        map['customFields'],
        (value) => pulumi.decodeObjectList(
          value,
          IndexingConfigurationThingGroupIndexingConfigurationCustomField
              .fromMap,
        ),
      ),
      managedFields: pulumi.decodeOptionalInput(
        map['managedFields'],
        (value) => pulumi.decodeObjectList(
          value,
          IndexingConfigurationThingGroupIndexingConfigurationManagedField
              .fromMap,
        ),
      ),
      thingGroupIndexingMode: pulumi.decodeInput(
        map['thingGroupIndexingMode'],
        pulumi.decodeString,
      ),
    );
  }
}
