// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_tool_data_store_tool_boost_spec.dart';
import 'app_version_snapshot_tool_data_store_tool_engine_source.dart';
import 'app_version_snapshot_tool_data_store_tool_modality_config.dart';

class const AppVersionSnapshotToolDataStoreTool({
  /// (Output)
  /// Boost specification to boost certain documents.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotToolDataStoreToolBoostSpec>?>?
  boostSpecs,

  /// The description of the app version.
  final pulumi.Input<String?>? description,

  /// (Output)
  /// Configuration for searching within an Engine, potentially targeting
  /// specific DataStores.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotToolDataStoreToolEngineSource>?>?
  engineSources,

  /// (Output)
  /// Number of search results to return per query.
  /// The default value is 10. The maximum allowed value is 10.
  final pulumi.Input<int?>? maxResults,

  /// (Output)
  /// The modality configs for the data store.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotToolDataStoreToolModalityConfig>?>?
  modalityConfigs,

  /// (Output)
  /// Identifier. The unique identifier of the toolset.
  /// Format:
  /// `projects/{project}/locations/{location}/apps/{app}/toolsets/{toolset}`
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boostSpecs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotToolDataStoreToolBoostSpec>,
            List<Map<String, dynamic>>
          >(
            boostSpecs,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotToolDataStoreToolBoostSpec,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'engineSources':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotToolDataStoreToolEngineSource>,
            List<Map<String, dynamic>>
          >(
            engineSources,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotToolDataStoreToolEngineSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxResults': ?maxResults,
      'modalityConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotToolDataStoreToolModalityConfig>,
            List<Map<String, dynamic>>
          >(
            modalityConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotToolDataStoreToolModalityConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boostSpecs: pulumi.decodeOptionalInput(
        map['boostSpecs'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotToolDataStoreToolBoostSpec.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      engineSources: pulumi.decodeOptionalInput(
        map['engineSources'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotToolDataStoreToolEngineSource.fromMap,
        ),
      ),
      maxResults: pulumi.decodeOptionalInput(
        map['maxResults'],
        pulumi.decodeInt,
      ),
      modalityConfigs: pulumi.decodeOptionalInput(
        map['modalityConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotToolDataStoreToolModalityConfig.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
