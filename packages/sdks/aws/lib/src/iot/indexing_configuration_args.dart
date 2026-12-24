// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'indexing_configuration_thing_group_indexing_configuration.dart';
import 'indexing_configuration_thing_indexing_configuration.dart';

/// {@template pulumi_iot_indexing_configuration_indexing_configuration_args_doc}
/// The set of arguments for IndexingConfiguration.
/// {@endtemplate}
/// {@macro pulumi_iot_indexing_configuration_indexing_configuration_args_doc}
class const IndexingConfigurationArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Thing group indexing configuration. See below.
  final pulumi.Input<IndexingConfigurationThingGroupIndexingConfiguration?>?
  thingGroupIndexingConfiguration,

  /// Thing indexing configuration. See below.
  final pulumi.Input<IndexingConfigurationThingIndexingConfiguration?>?
  thingIndexingConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'thingGroupIndexingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IndexingConfigurationThingGroupIndexingConfiguration,
            Map<String, dynamic>
          >(thingGroupIndexingConfiguration, (value) => value.toMap()),
      'thingIndexingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IndexingConfigurationThingIndexingConfiguration,
            Map<String, dynamic>
          >(thingIndexingConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      thingGroupIndexingConfiguration: pulumi.decodeOptionalObjectInput(
        map['thingGroupIndexingConfiguration'],
        IndexingConfigurationThingGroupIndexingConfiguration.fromMap,
      ),
      thingIndexingConfiguration: pulumi.decodeOptionalObjectInput(
        map['thingIndexingConfiguration'],
        IndexingConfigurationThingIndexingConfiguration.fromMap,
      ),
    );
  }
}
