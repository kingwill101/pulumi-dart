// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A configuration for running an Apache PySpark (https://spark.apache.org/docs/latest/api/python/getting_started/quickstart.html) batch workload.
class const PySparkBatch({
  /// Optional. HCFS URIs of archives to be extracted into the working directory of each executor. Supported file types: .jar, .tar, .tar.gz, .tgz, and .zip.
  final pulumi.Input<List<String>?>? archiveUris,

  /// Optional. The arguments to pass to the driver. Do not include arguments that can be set as batch properties, such as --conf, since a collision can occur that causes an incorrect batch submission.
  final pulumi.Input<List<String>?>? args,

  /// Optional. HCFS URIs of files to be placed in the working directory of each executor.
  final pulumi.Input<List<String>?>? fileUris,

  /// Optional. HCFS URIs of jar files to add to the classpath of the Spark driver and tasks.
  final pulumi.Input<List<String>?>? jarFileUris,

  /// The HCFS URI of the main Python file to use as the Spark driver. Must be a .py file.
  required final pulumi.Input<String> mainPythonFileUri,

  /// Optional. HCFS file URIs of Python files to pass to the PySpark framework. Supported file types: .py, .egg, and .zip.
  final pulumi.Input<List<String>?>? pythonFileUris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveUris': ?archiveUris,
      'args': ?args,
      'fileUris': ?fileUris,
      'jarFileUris': ?jarFileUris,
      'mainPythonFileUri': mainPythonFileUri,
      'pythonFileUris': ?pythonFileUris,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveUris: pulumi.decodeOptionalInput(
        map['archiveUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fileUris: pulumi.decodeOptionalInput(
        map['fileUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      jarFileUris: pulumi.decodeOptionalInput(
        map['jarFileUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mainPythonFileUri: pulumi.decodeInput(
        map['mainPythonFileUri'],
        pulumi.decodeString,
      ),
      pythonFileUris: pulumi.decodeOptionalInput(
        map['pythonFileUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
