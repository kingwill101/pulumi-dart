// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gradientai_indexing_job_data_sources_indexed_data_source.dart';

/// Result data returned by getGradientaiIndexingJobDataSources.
class const GetGradientaiIndexingJobDataSourcesResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetGradientaiIndexingJobDataSourcesIndexedDataSource>?
  indexedDataSources,
  final String? indexingJobUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'indexedDataSources': ?switch (indexedDataSources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiIndexingJobDataSourcesIndexedDataSource,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'indexingJobUuid': ?indexingJobUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      indexedDataSources: pulumi.decodeOptional(
        map['indexedDataSources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiIndexingJobDataSourcesIndexedDataSource.fromMap,
        ),
      ),
      indexingJobUuid: pulumi.decodeOptional(
        map['indexingJobUuid'],
        pulumi.decodeString,
      ),
    );
  }
}
