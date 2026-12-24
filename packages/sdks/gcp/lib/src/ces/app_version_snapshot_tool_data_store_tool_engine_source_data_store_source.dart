// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_tool_data_store_tool_engine_source_data_store_source_data_store.dart';

class const AppVersionSnapshotToolDataStoreToolEngineSourceDataStoreSource({
  /// (Output)
  /// A DataStore resource in Vertex AI Search.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      AppVersionSnapshotToolDataStoreToolEngineSourceDataStoreSourceDataStore
    >?
  >?
  dataStores,

  /// (Output)
  /// Filter specification for the DataStore.
  /// See:
  /// https://cloud.google.com/generative-ai-app-builder/docs/filter-search-metadata
  final pulumi.Input<String?>? filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStores':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AppVersionSnapshotToolDataStoreToolEngineSourceDataStoreSourceDataStore
            >,
            List<Map<String, dynamic>>
          >(
            dataStores,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotToolDataStoreToolEngineSourceDataStoreSourceDataStore,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'filter': ?filter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStores: pulumi.decodeOptionalInput(
        map['dataStores'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotToolDataStoreToolEngineSourceDataStoreSourceDataStore
              .fromMap,
        ),
      ),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
    );
  }
}
