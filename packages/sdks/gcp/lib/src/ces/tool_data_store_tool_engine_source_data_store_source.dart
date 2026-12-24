// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_data_store_tool_engine_source_data_store_source_data_store.dart';

class const ToolDataStoreToolEngineSourceDataStoreSource({
  /// A DataStore resource in Vertex AI Search.
  /// Structure is documented below.
  final pulumi.Input<ToolDataStoreToolEngineSourceDataStoreSourceDataStore?>?
  dataStore,

  /// Filter specification for the DataStore.
  /// See:
  /// https://cloud.google.com/generative-ai-app-builder/docs/filter-search-metadata
  final pulumi.Input<String?>? filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStore':
          ?pulumi.Input.mapOptionalInputValue<
            ToolDataStoreToolEngineSourceDataStoreSourceDataStore,
            Map<String, dynamic>
          >(dataStore, (value) => value.toMap()),
      'filter': ?filter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStore: pulumi.decodeOptionalObjectInput(
        map['dataStore'],
        ToolDataStoreToolEngineSourceDataStoreSourceDataStore.fromMap,
      ),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
    );
  }
}
