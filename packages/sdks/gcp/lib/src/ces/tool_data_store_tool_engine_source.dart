// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_data_store_tool_engine_source_data_store_source.dart';

class const ToolDataStoreToolEngineSource({
  /// Use to target specific DataStores within the Engine.
  /// If empty, the search applies to all DataStores associated with the
  /// Engine.
  /// Structure is documented below.
  final pulumi.Input<List<ToolDataStoreToolEngineSourceDataStoreSource>?>?
  dataStoreSources,

  /// Full resource name of the Engine.
  /// Format:
  /// `projects/{project}/locations/{location}/collections/{collection}/engines/{engine}`
  required final pulumi.Input<String> engine,

  /// A filter applied to the search across the Engine. Not relevant and not
  /// used if 'data_store_sources' is provided.
  /// See:
  /// https://cloud.google.com/generative-ai-app-builder/docs/filter-search-metadata
  final pulumi.Input<String?>? filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStoreSources':
          ?pulumi.Input.mapOptionalInputValue<
            List<ToolDataStoreToolEngineSourceDataStoreSource>,
            List<Map<String, dynamic>>
          >(
            dataStoreSources,
            (value) =>
                pulumi.Input.encodeList<
                  ToolDataStoreToolEngineSourceDataStoreSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'engine': engine,
      'filter': ?filter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStoreSources: pulumi.decodeOptionalInput(
        map['dataStoreSources'],
        (value) => pulumi.decodeObjectList(
          value,
          ToolDataStoreToolEngineSourceDataStoreSource.fromMap,
        ),
      ),
      engine: pulumi.decodeInput(map['engine'], pulumi.decodeString),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
    );
  }
}
