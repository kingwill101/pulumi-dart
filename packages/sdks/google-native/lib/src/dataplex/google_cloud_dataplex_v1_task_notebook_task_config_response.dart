// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_task_infrastructure_spec_response.dart';

/// Config for running scheduled notebooks.
class const GoogleCloudDataplexV1TaskNotebookTaskConfigResponse({
  /// Optional. Cloud Storage URIs of archives to be extracted into the working directory of each executor. Supported file types: .jar, .tar, .tar.gz, .tgz, and .zip.
  required final pulumi.Input<List<String>> archiveUris,

  /// Optional. Cloud Storage URIs of files to be placed in the working directory of each executor.
  required final pulumi.Input<List<String>> fileUris,

  /// Optional. Infrastructure specification for the execution.
  required final pulumi.Input<
    GoogleCloudDataplexV1TaskInfrastructureSpecResponse
  >
  infrastructureSpec,

  /// Path to input notebook. This can be the Cloud Storage URI of the notebook file or the path to a Notebook Content. The execution args are accessible as environment variables (TASK_key=value).
  required final pulumi.Input<String> notebook,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveUris': archiveUris,
      'fileUris': fileUris,
      'infrastructureSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1TaskInfrastructureSpecResponse,
            Map<String, dynamic>
          >(infrastructureSpec, (value) => value.toMap()),
      'notebook': notebook,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveUris: pulumi.decodeInput(
        map['archiveUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fileUris: pulumi.decodeInput(
        map['fileUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      infrastructureSpec: pulumi.decodeObjectInput(
        map['infrastructureSpec'],
        GoogleCloudDataplexV1TaskInfrastructureSpecResponse.fromMap,
      ),
      notebook: pulumi.decodeInput(map['notebook'], pulumi.decodeString),
    );
  }
}
