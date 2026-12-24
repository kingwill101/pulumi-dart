// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logging_config_response_dataproc_v1beta2.dart';

/// A Dataproc job for running Apache PySpark (https://spark.apache.org/docs/0.9.0/python-programming-guide.html) applications on YARN.
class const PySparkJobResponseDataprocV1beta2({
  /// Optional. HCFS URIs of archives to be extracted into the working directory of each executor. Supported file types: .jar, .tar, .tar.gz, .tgz, and .zip.
  required final pulumi.Input<List<String>> archiveUris,

  /// Optional. The arguments to pass to the driver. Do not include arguments, such as --conf, that can be set as job properties, since a collision may occur that causes an incorrect job submission.
  required final pulumi.Input<List<String>> args,

  /// Optional. HCFS URIs of files to be placed in the working directory of each executor. Useful for naively parallel tasks.
  required final pulumi.Input<List<String>> fileUris,

  /// Optional. HCFS URIs of jar files to add to the CLASSPATHs of the Python driver and tasks.
  required final pulumi.Input<List<String>> jarFileUris,

  /// Optional. The runtime log config for job execution.
  required final pulumi.Input<LoggingConfigResponseDataprocV1beta2>
  loggingConfig,

  /// The HCFS URI of the main Python file to use as the driver. Must be a .py file.
  required final pulumi.Input<String> mainPythonFileUri,

  /// Optional. A mapping of property names to values, used to configure PySpark. Properties that conflict with values set by the Dataproc API may be overwritten. Can include properties set in /etc/spark/conf/spark-defaults.conf and classes in user code.
  required final pulumi.Input<Map<String, String>> properties,

  /// Optional. HCFS file URIs of Python files to pass to the PySpark framework. Supported file types: .py, .egg, and .zip.
  required final pulumi.Input<List<String>> pythonFileUris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveUris': archiveUris,
      'args': args,
      'fileUris': fileUris,
      'jarFileUris': jarFileUris,
      'loggingConfig':
          pulumi.Input.mapInputValue<
            LoggingConfigResponseDataprocV1beta2,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
      'mainPythonFileUri': mainPythonFileUri,
      'properties': properties,
      'pythonFileUris': pythonFileUris,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveUris: pulumi.decodeInput(
        map['archiveUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      args: pulumi.decodeInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fileUris: pulumi.decodeInput(
        map['fileUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      jarFileUris: pulumi.decodeInput(
        map['jarFileUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loggingConfig: pulumi.decodeObjectInput(
        map['loggingConfig'],
        LoggingConfigResponseDataprocV1beta2.fromMap,
      ),
      mainPythonFileUri: pulumi.decodeInput(
        map['mainPythonFileUri'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      pythonFileUris: pulumi.decodeInput(
        map['pythonFileUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
