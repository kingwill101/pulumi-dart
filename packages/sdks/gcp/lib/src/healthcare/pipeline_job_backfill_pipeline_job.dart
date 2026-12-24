// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelineJobBackfillPipelineJob({
  /// Specifies the mapping pipeline job to backfill, the name format
  /// should follow: projects/{projectId}/locations/{locationId}/datasets/{datasetId}/pipelineJobs/{pipelineJobId}.
  final pulumi.Input<String?>? mappingPipelineJob,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mappingPipelineJob': ?mappingPipelineJob};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mappingPipelineJob: pulumi.decodeOptionalInput(
        map['mappingPipelineJob'],
        pulumi.decodeString,
      ),
    );
  }
}
