// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'worker_settings_response.dart';

/// Taskrunner configuration settings.
class const TaskRunnerSettingsResponse({
  /// Whether to also send taskrunner log info to stderr.
  required final pulumi.Input<bool> alsologtostderr,

  /// The location on the worker for task-specific subdirectories.
  required final pulumi.Input<String> baseTaskDir,

  /// The base URL for the taskrunner to use when accessing Google Cloud APIs. When workers access Google Cloud APIs, they logically do so via relative URLs. If this field is specified, it supplies the base URL to use for resolving these relative URLs. The normative algorithm used is defined by RFC 1808, "Relative Uniform Resource Locators". If not specified, the default value is "http://www.googleapis.com/"
  required final pulumi.Input<String> baseUrl,

  /// The file to store preprocessing commands in.
  required final pulumi.Input<String> commandlinesFileName,

  /// Whether to continue taskrunner if an exception is hit.
  required final pulumi.Input<bool> continueOnException,

  /// The API version of endpoint, e.g. "v1b3"
  required final pulumi.Input<String> dataflowApiVersion,

  /// The command to launch the worker harness.
  required final pulumi.Input<String> harnessCommand,

  /// The suggested backend language.
  required final pulumi.Input<String> languageHint,

  /// The directory on the VM to store logs.
  required final pulumi.Input<String> logDir,

  /// Whether to send taskrunner log info to Google Compute Engine VM serial console.
  required final pulumi.Input<bool> logToSerialconsole,

  /// Indicates where to put logs. If this is not specified, the logs will not be uploaded. The supported resource type is: Google Cloud Storage: storage.googleapis.com/{bucket}/{object} bucket.storage.googleapis.com/{object}
  required final pulumi.Input<String> logUploadLocation,

  /// The OAuth2 scopes to be requested by the taskrunner in order to access the Cloud Dataflow API.
  required final pulumi.Input<List<String>> oauthScopes,

  /// The settings to pass to the parallel worker harness.
  required final pulumi.Input<WorkerSettingsResponse> parallelWorkerSettings,

  /// The streaming worker main class name.
  required final pulumi.Input<String> streamingWorkerMainClass,

  /// The UNIX group ID on the worker VM to use for tasks launched by taskrunner; e.g. "wheel".
  required final pulumi.Input<String> taskGroup,

  /// The UNIX user ID on the worker VM to use for tasks launched by taskrunner; e.g. "root".
  required final pulumi.Input<String> taskUser,

  /// The prefix of the resources the taskrunner should use for temporary storage. The supported resource type is: Google Cloud Storage: storage.googleapis.com/{bucket}/{object} bucket.storage.googleapis.com/{object}
  required final pulumi.Input<String> tempStoragePrefix,

  /// The ID string of the VM.
  required final pulumi.Input<String> vmId,

  /// The file to store the workflow in.
  required final pulumi.Input<String> workflowFileName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alsologtostderr': alsologtostderr,
      'baseTaskDir': baseTaskDir,
      'baseUrl': baseUrl,
      'commandlinesFileName': commandlinesFileName,
      'continueOnException': continueOnException,
      'dataflowApiVersion': dataflowApiVersion,
      'harnessCommand': harnessCommand,
      'languageHint': languageHint,
      'logDir': logDir,
      'logToSerialconsole': logToSerialconsole,
      'logUploadLocation': logUploadLocation,
      'oauthScopes': oauthScopes,
      'parallelWorkerSettings':
          pulumi.Input.mapInputValue<
            WorkerSettingsResponse,
            Map<String, dynamic>
          >(parallelWorkerSettings, (value) => value.toMap()),
      'streamingWorkerMainClass': streamingWorkerMainClass,
      'taskGroup': taskGroup,
      'taskUser': taskUser,
      'tempStoragePrefix': tempStoragePrefix,
      'vmId': vmId,
      'workflowFileName': workflowFileName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alsologtostderr: pulumi.decodeInput(
        map['alsologtostderr'],
        pulumi.decodeBool,
      ),
      baseTaskDir: pulumi.decodeInput(map['baseTaskDir'], pulumi.decodeString),
      baseUrl: pulumi.decodeInput(map['baseUrl'], pulumi.decodeString),
      commandlinesFileName: pulumi.decodeInput(
        map['commandlinesFileName'],
        pulumi.decodeString,
      ),
      continueOnException: pulumi.decodeInput(
        map['continueOnException'],
        pulumi.decodeBool,
      ),
      dataflowApiVersion: pulumi.decodeInput(
        map['dataflowApiVersion'],
        pulumi.decodeString,
      ),
      harnessCommand: pulumi.decodeInput(
        map['harnessCommand'],
        pulumi.decodeString,
      ),
      languageHint: pulumi.decodeInput(
        map['languageHint'],
        pulumi.decodeString,
      ),
      logDir: pulumi.decodeInput(map['logDir'], pulumi.decodeString),
      logToSerialconsole: pulumi.decodeInput(
        map['logToSerialconsole'],
        pulumi.decodeBool,
      ),
      logUploadLocation: pulumi.decodeInput(
        map['logUploadLocation'],
        pulumi.decodeString,
      ),
      oauthScopes: pulumi.decodeInput(
        map['oauthScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parallelWorkerSettings: pulumi.decodeObjectInput(
        map['parallelWorkerSettings'],
        WorkerSettingsResponse.fromMap,
      ),
      streamingWorkerMainClass: pulumi.decodeInput(
        map['streamingWorkerMainClass'],
        pulumi.decodeString,
      ),
      taskGroup: pulumi.decodeInput(map['taskGroup'], pulumi.decodeString),
      taskUser: pulumi.decodeInput(map['taskUser'], pulumi.decodeString),
      tempStoragePrefix: pulumi.decodeInput(
        map['tempStoragePrefix'],
        pulumi.decodeString,
      ),
      vmId: pulumi.decodeInput(map['vmId'], pulumi.decodeString),
      workflowFileName: pulumi.decodeInput(
        map['workflowFileName'],
        pulumi.decodeString,
      ),
    );
  }
}
