// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_data_store_tool_boost_spec.dart';
import 'tool_data_store_tool_data_store_source.dart';
import 'tool_data_store_tool_engine_source.dart';
import 'tool_data_store_tool_modality_config.dart';

class const ToolDataStoreTool({
  /// Boost specification to boost certain documents.
  /// Structure is documented below.
  final pulumi.Input<List<ToolDataStoreToolBoostSpec>?>? boostSpecs,

  /// Optional. Search within a single specific DataStore.
  /// Structure is documented below.
  final pulumi.Input<ToolDataStoreToolDataStoreSource?>? dataStoreSource,

  /// The tool description.
  final pulumi.Input<String?>? description,

  /// Configuration for searching within an Engine, potentially targeting
  /// specific DataStores.
  /// Structure is documented below.
  final pulumi.Input<ToolDataStoreToolEngineSource?>? engineSource,

  /// Optional. The filter parameter behavior.
  /// Possible values:
  /// FILTER_PARAMETER_BEHAVIOR_UNSPECIFIED
  /// ALWAYS_INCLUDE
  /// NEVER_INCLUDE
  /// Possible values are: `FILTER_PARAMETER_BEHAVIOR_UNSPECIFIED`, `ALWAYS_INCLUDE`, `NEVER_INCLUDE`.
  final pulumi.Input<String?>? filterParameterBehavior,

  /// (Optional, Deprecated)
  /// Number of search results to return per query.
  /// The default value is 10. The maximum allowed value is 10.
  ///
  /// &gt; **Warning:** `maxResults` is deprecated and will be removed in a future release.
  final pulumi.Input<int?>? maxResults,

  /// The modality configs for the data store.
  /// Structure is documented below.
  final pulumi.Input<List<ToolDataStoreToolModalityConfig>?>? modalityConfigs,

  /// The data store tool name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boostSpecs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ToolDataStoreToolBoostSpec>,
            List<Map<String, dynamic>>
          >(
            boostSpecs,
            (value) =>
                pulumi.Input.encodeList<
                  ToolDataStoreToolBoostSpec,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataStoreSource':
          ?pulumi.Input.mapOptionalInputValue<
            ToolDataStoreToolDataStoreSource,
            Map<String, dynamic>
          >(dataStoreSource, (value) => value.toMap()),
      'description': ?description,
      'engineSource':
          ?pulumi.Input.mapOptionalInputValue<
            ToolDataStoreToolEngineSource,
            Map<String, dynamic>
          >(engineSource, (value) => value.toMap()),
      'filterParameterBehavior': ?filterParameterBehavior,
      'maxResults': ?maxResults,
      'modalityConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ToolDataStoreToolModalityConfig>,
            List<Map<String, dynamic>>
          >(
            modalityConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ToolDataStoreToolModalityConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boostSpecs: pulumi.decodeOptionalInput(
        map['boostSpecs'],
        (value) =>
            pulumi.decodeObjectList(value, ToolDataStoreToolBoostSpec.fromMap),
      ),
      dataStoreSource: pulumi.decodeOptionalObjectInput(
        map['dataStoreSource'],
        ToolDataStoreToolDataStoreSource.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      engineSource: pulumi.decodeOptionalObjectInput(
        map['engineSource'],
        ToolDataStoreToolEngineSource.fromMap,
      ),
      filterParameterBehavior: pulumi.decodeOptionalInput(
        map['filterParameterBehavior'],
        pulumi.decodeString,
      ),
      maxResults: pulumi.decodeOptionalInput(
        map['maxResults'],
        pulumi.decodeInt,
      ),
      modalityConfigs: pulumi.decodeOptionalInput(
        map['modalityConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ToolDataStoreToolModalityConfig.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
