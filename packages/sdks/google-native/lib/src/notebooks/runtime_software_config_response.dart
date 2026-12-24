// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_image_response.dart';

/// Specifies the selection and configuration of software inside the runtime. The properties to set on runtime. Properties keys are specified in `key:value` format, for example: * `idle_shutdown: true` * `idle_shutdown_timeout: 180` * `enable_health_monitoring: true`
class const RuntimeSoftwareConfigResponse({
  /// Specify a custom Cloud Storage path where the GPU driver is stored. If not specified, we'll automatically choose from official GPU drivers.
  required final pulumi.Input<String> customGpuDriverPath,

  /// Bool indicating whether JupyterLab terminal will be available or not. Default: False
  required final pulumi.Input<bool> disableTerminal,

  /// Verifies core internal services are running. Default: True
  required final pulumi.Input<bool> enableHealthMonitoring,

  /// Runtime will automatically shutdown after idle_shutdown_time. Default: True
  required final pulumi.Input<bool> idleShutdown,

  /// Time in minutes to wait before shutting down runtime. Default: 180 minutes
  required final pulumi.Input<int> idleShutdownTimeout,

  /// Install Nvidia Driver automatically. Default: True
  required final pulumi.Input<bool> installGpuDriver,

  /// Optional. Use a list of container images to use as Kernels in the notebook instance.
  required final pulumi.Input<List<ContainerImageResponse>> kernels,

  /// Bool indicating whether mixer client should be disabled. Default: False
  required final pulumi.Input<bool> mixerDisabled,

  /// Cron expression in UTC timezone, used to schedule instance auto upgrade. Please follow the [cron format](https://en.wikipedia.org/wiki/Cron).
  required final pulumi.Input<String> notebookUpgradeSchedule,

  /// Path to a Bash script that automatically runs after a notebook instance fully boots up. The path must be a URL or Cloud Storage path (`gs://path-to-file/file-name`).
  required final pulumi.Input<String> postStartupScript,

  /// Behavior for the post startup script.
  required final pulumi.Input<String> postStartupScriptBehavior,

  /// Bool indicating whether an newer image is available in an image family.
  required final pulumi.Input<bool> upgradeable,

  /// version of boot image such as M100, from release label of the image.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customGpuDriverPath': customGpuDriverPath,
      'disableTerminal': disableTerminal,
      'enableHealthMonitoring': enableHealthMonitoring,
      'idleShutdown': idleShutdown,
      'idleShutdownTimeout': idleShutdownTimeout,
      'installGpuDriver': installGpuDriver,
      'kernels':
          pulumi.Input.mapInputValue<
            List<ContainerImageResponse>,
            List<Map<String, dynamic>>
          >(
            kernels,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerImageResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mixerDisabled': mixerDisabled,
      'notebookUpgradeSchedule': notebookUpgradeSchedule,
      'postStartupScript': postStartupScript,
      'postStartupScriptBehavior': postStartupScriptBehavior,
      'upgradeable': upgradeable,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customGpuDriverPath: pulumi.decodeInput(
        map['customGpuDriverPath'],
        pulumi.decodeString,
      ),
      disableTerminal: pulumi.decodeInput(
        map['disableTerminal'],
        pulumi.decodeBool,
      ),
      enableHealthMonitoring: pulumi.decodeInput(
        map['enableHealthMonitoring'],
        pulumi.decodeBool,
      ),
      idleShutdown: pulumi.decodeInput(map['idleShutdown'], pulumi.decodeBool),
      idleShutdownTimeout: pulumi.decodeInput(
        map['idleShutdownTimeout'],
        pulumi.decodeInt,
      ),
      installGpuDriver: pulumi.decodeInput(
        map['installGpuDriver'],
        pulumi.decodeBool,
      ),
      kernels: pulumi.decodeInput(
        map['kernels'],
        (value) =>
            pulumi.decodeObjectList(value, ContainerImageResponse.fromMap),
      ),
      mixerDisabled: pulumi.decodeInput(
        map['mixerDisabled'],
        pulumi.decodeBool,
      ),
      notebookUpgradeSchedule: pulumi.decodeInput(
        map['notebookUpgradeSchedule'],
        pulumi.decodeString,
      ),
      postStartupScript: pulumi.decodeInput(
        map['postStartupScript'],
        pulumi.decodeString,
      ),
      postStartupScriptBehavior: pulumi.decodeInput(
        map['postStartupScriptBehavior'],
        pulumi.decodeString,
      ),
      upgradeable: pulumi.decodeInput(map['upgradeable'], pulumi.decodeBool),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
