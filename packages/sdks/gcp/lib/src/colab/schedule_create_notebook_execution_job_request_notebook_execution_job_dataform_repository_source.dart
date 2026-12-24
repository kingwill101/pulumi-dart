// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobDataformRepositorySource({
  /// The commit SHA to read repository with. If unset, the file will be read at HEAD.
  final pulumi.Input<String?>? commitSha,

  /// The resource name of the Dataform Repository. Format: `projects/{project_id}/locations/{location}/repositories/{repository_id}`
  required final pulumi.Input<String> dataformRepositoryResourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commitSha': ?commitSha,
      'dataformRepositoryResourceName': dataformRepositoryResourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commitSha: pulumi.decodeOptionalInput(
        map['commitSha'],
        pulumi.decodeString,
      ),
      dataformRepositoryResourceName: pulumi.decodeInput(
        map['dataformRepositoryResourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
