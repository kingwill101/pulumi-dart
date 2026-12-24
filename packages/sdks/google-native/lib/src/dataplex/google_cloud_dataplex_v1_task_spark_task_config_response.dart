// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_task_infrastructure_spec_response.dart';

/// User-specified config for running a Spark task.
class const GoogleCloudDataplexV1TaskSparkTaskConfigResponse({
  /// Optional. Cloud Storage URIs of archives to be extracted into the working directory of each executor. Supported file types: .jar, .tar, .tar.gz, .tgz, and .zip.
  required final pulumi.Input<List<String>> archiveUris,

  /// Optional. Cloud Storage URIs of files to be placed in the working directory of each executor.
  required final pulumi.Input<List<String>> fileUris,

  /// Optional. Infrastructure specification for the execution.
  required final pulumi.Input<
    GoogleCloudDataplexV1TaskInfrastructureSpecResponse
  >
  infrastructureSpec,

  /// The name of the driver's main class. The jar file that contains the class must be in the default CLASSPATH or specified in jar_file_uris. The execution args are passed in as a sequence of named process arguments (--key=value).
  required final pulumi.Input<String> mainClass,

  /// The Cloud Storage URI of the jar file that contains the main class. The execution args are passed in as a sequence of named process arguments (--key=value).
  required final pulumi.Input<String> mainJarFileUri,

  /// The Gcloud Storage URI of the main Python file to use as the driver. Must be a .py file. The execution args are passed in as a sequence of named process arguments (--key=value).
  required final pulumi.Input<String> pythonScriptFile,

  /// The query text. The execution args are used to declare a set of script variables (set key="value";).
  required final pulumi.Input<String> sqlScript,

  /// A reference to a query file. This can be the Cloud Storage URI of the query file or it can the path to a SqlScript Content. The execution args are used to declare a set of script variables (set key="value";).
  required final pulumi.Input<String> sqlScriptFile,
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
      'mainClass': mainClass,
      'mainJarFileUri': mainJarFileUri,
      'pythonScriptFile': pythonScriptFile,
      'sqlScript': sqlScript,
      'sqlScriptFile': sqlScriptFile,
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
      mainClass: pulumi.decodeInput(map['mainClass'], pulumi.decodeString),
      mainJarFileUri: pulumi.decodeInput(
        map['mainJarFileUri'],
        pulumi.decodeString,
      ),
      pythonScriptFile: pulumi.decodeInput(
        map['pythonScriptFile'],
        pulumi.decodeString,
      ),
      sqlScript: pulumi.decodeInput(map['sqlScript'], pulumi.decodeString),
      sqlScriptFile: pulumi.decodeInput(
        map['sqlScriptFile'],
        pulumi.decodeString,
      ),
    );
  }
}
