// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_task_infrastructure_spec.dart';

/// Config for running scheduled notebooks.
class const GoogleCloudDataplexV1TaskNotebookTaskConfig({
  /// Optional. Cloud Storage URIs of archives to be extracted into the working directory of each executor. Supported file types: .jar, .tar, .tar.gz, .tgz, and .zip.
  final pulumi.Input<List<String>?>? archiveUris,

  /// Optional. Cloud Storage URIs of files to be placed in the working directory of each executor.
  final pulumi.Input<List<String>?>? fileUris,

  /// Optional. Infrastructure specification for the execution.
  final pulumi.Input<GoogleCloudDataplexV1TaskInfrastructureSpec?>?
  infrastructureSpec,

  /// Path to input notebook. This can be the Cloud Storage URI of the notebook file or the path to a Notebook Content. The execution args are accessible as environment variables (TASK_key=value).
  required final pulumi.Input<String> notebook,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveUris': ?archiveUris,
      'fileUris': ?fileUris,
      'infrastructureSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1TaskInfrastructureSpec,
            Map<String, dynamic>
          >(infrastructureSpec, (value) => value.toMap()),
      'notebook': notebook,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveUris: pulumi.decodeOptionalInput(
        map['archiveUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fileUris: pulumi.decodeOptionalInput(
        map['fileUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      infrastructureSpec: pulumi.decodeOptionalObjectInput(
        map['infrastructureSpec'],
        GoogleCloudDataplexV1TaskInfrastructureSpec.fromMap,
      ),
      notebook: pulumi.decodeInput(map['notebook'], pulumi.decodeString),
    );
  }
}
