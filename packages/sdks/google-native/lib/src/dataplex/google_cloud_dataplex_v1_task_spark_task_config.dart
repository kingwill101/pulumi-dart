// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_task_infrastructure_spec.dart';

/// User-specified config for running a Spark task.
class const GoogleCloudDataplexV1TaskSparkTaskConfig({
  /// Optional. Cloud Storage URIs of archives to be extracted into the working directory of each executor. Supported file types: .jar, .tar, .tar.gz, .tgz, and .zip.
  final pulumi.Input<List<String>?>? archiveUris,

  /// Optional. Cloud Storage URIs of files to be placed in the working directory of each executor.
  final pulumi.Input<List<String>?>? fileUris,

  /// Optional. Infrastructure specification for the execution.
  final pulumi.Input<GoogleCloudDataplexV1TaskInfrastructureSpec?>?
  infrastructureSpec,

  /// The name of the driver's main class. The jar file that contains the class must be in the default CLASSPATH or specified in jar_file_uris. The execution args are passed in as a sequence of named process arguments (--key=value).
  final pulumi.Input<String?>? mainClass,

  /// The Cloud Storage URI of the jar file that contains the main class. The execution args are passed in as a sequence of named process arguments (--key=value).
  final pulumi.Input<String?>? mainJarFileUri,

  /// The Gcloud Storage URI of the main Python file to use as the driver. Must be a .py file. The execution args are passed in as a sequence of named process arguments (--key=value).
  final pulumi.Input<String?>? pythonScriptFile,

  /// The query text. The execution args are used to declare a set of script variables (set key="value";).
  final pulumi.Input<String?>? sqlScript,

  /// A reference to a query file. This can be the Cloud Storage URI of the query file or it can the path to a SqlScript Content. The execution args are used to declare a set of script variables (set key="value";).
  final pulumi.Input<String?>? sqlScriptFile,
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
      'mainClass': ?mainClass,
      'mainJarFileUri': ?mainJarFileUri,
      'pythonScriptFile': ?pythonScriptFile,
      'sqlScript': ?sqlScript,
      'sqlScriptFile': ?sqlScriptFile,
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
      mainClass: pulumi.decodeOptionalInput(
        map['mainClass'],
        pulumi.decodeString,
      ),
      mainJarFileUri: pulumi.decodeOptionalInput(
        map['mainJarFileUri'],
        pulumi.decodeString,
      ),
      pythonScriptFile: pulumi.decodeOptionalInput(
        map['pythonScriptFile'],
        pulumi.decodeString,
      ),
      sqlScript: pulumi.decodeOptionalInput(
        map['sqlScript'],
        pulumi.decodeString,
      ),
      sqlScriptFile: pulumi.decodeOptionalInput(
        map['sqlScriptFile'],
        pulumi.decodeString,
      ),
    );
  }
}
