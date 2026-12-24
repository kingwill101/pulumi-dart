// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_gradientai_indexing_job_data_sources_get_gradientai_indexing_job_data_sources_args_doc}
/// Arguments for getGradientaiIndexingJobDataSources.
/// {@endtemplate}
/// {@macro pulumi_index_get_gradientai_indexing_job_data_sources_get_gradientai_indexing_job_data_sources_args_doc}
class const GetGradientaiIndexingJobDataSourcesArgs({
  required final pulumi.Input<String> indexingJobUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'indexingJobUuid': indexingJobUuid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      indexingJobUuid: pulumi.decodeInput(
        map['indexingJobUuid'],
        pulumi.decodeString,
      ),
    );
  }
}
