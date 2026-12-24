// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_image.dart';
import 'runtime_software_config_post_startup_script_behavior.dart';

/// Specifies the selection and configuration of software inside the runtime. The properties to set on runtime. Properties keys are specified in `key:value` format, for example: * `idle_shutdown: true` * `idle_shutdown_timeout: 180` * `enable_health_monitoring: true`
class const RuntimeSoftwareConfig({
  /// Specify a custom Cloud Storage path where the GPU driver is stored. If not specified, we'll automatically choose from official GPU drivers.
  final pulumi.Input<String?>? customGpuDriverPath,

  /// Bool indicating whether JupyterLab terminal will be available or not. Default: False
  final pulumi.Input<bool?>? disableTerminal,

  /// Verifies core internal services are running. Default: True
  final pulumi.Input<bool?>? enableHealthMonitoring,

  /// Runtime will automatically shutdown after idle_shutdown_time. Default: True
  final pulumi.Input<bool?>? idleShutdown,

  /// Time in minutes to wait before shutting down runtime. Default: 180 minutes
  final pulumi.Input<int?>? idleShutdownTimeout,

  /// Install Nvidia Driver automatically. Default: True
  final pulumi.Input<bool?>? installGpuDriver,

  /// Optional. Use a list of container images to use as Kernels in the notebook instance.
  final pulumi.Input<List<ContainerImage>?>? kernels,

  /// Bool indicating whether mixer client should be disabled. Default: False
  final pulumi.Input<bool?>? mixerDisabled,

  /// Cron expression in UTC timezone, used to schedule instance auto upgrade. Please follow the [cron format](https://en.wikipedia.org/wiki/Cron).
  final pulumi.Input<String?>? notebookUpgradeSchedule,

  /// Path to a Bash script that automatically runs after a notebook instance fully boots up. The path must be a URL or Cloud Storage path (`gs://path-to-file/file-name`).
  final pulumi.Input<String?>? postStartupScript,

  /// Behavior for the post startup script.
  final pulumi.Input<RuntimeSoftwareConfigPostStartupScriptBehavior?>?
  postStartupScriptBehavior,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customGpuDriverPath': ?customGpuDriverPath,
      'disableTerminal': ?disableTerminal,
      'enableHealthMonitoring': ?enableHealthMonitoring,
      'idleShutdown': ?idleShutdown,
      'idleShutdownTimeout': ?idleShutdownTimeout,
      'installGpuDriver': ?installGpuDriver,
      'kernels':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContainerImage>,
            List<Map<String, dynamic>>
          >(
            kernels,
            (value) =>
                pulumi.Input.encodeList<ContainerImage, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'mixerDisabled': ?mixerDisabled,
      'notebookUpgradeSchedule': ?notebookUpgradeSchedule,
      'postStartupScript': ?postStartupScript,
      'postStartupScriptBehavior':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeSoftwareConfigPostStartupScriptBehavior,
            String
          >(postStartupScriptBehavior, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customGpuDriverPath: pulumi.decodeOptionalInput(
        map['customGpuDriverPath'],
        pulumi.decodeString,
      ),
      disableTerminal: pulumi.decodeOptionalInput(
        map['disableTerminal'],
        pulumi.decodeBool,
      ),
      enableHealthMonitoring: pulumi.decodeOptionalInput(
        map['enableHealthMonitoring'],
        pulumi.decodeBool,
      ),
      idleShutdown: pulumi.decodeOptionalInput(
        map['idleShutdown'],
        pulumi.decodeBool,
      ),
      idleShutdownTimeout: pulumi.decodeOptionalInput(
        map['idleShutdownTimeout'],
        pulumi.decodeInt,
      ),
      installGpuDriver: pulumi.decodeOptionalInput(
        map['installGpuDriver'],
        pulumi.decodeBool,
      ),
      kernels: pulumi.decodeOptionalInput(
        map['kernels'],
        (value) => pulumi.decodeObjectList(value, ContainerImage.fromMap),
      ),
      mixerDisabled: pulumi.decodeOptionalInput(
        map['mixerDisabled'],
        pulumi.decodeBool,
      ),
      notebookUpgradeSchedule: pulumi.decodeOptionalInput(
        map['notebookUpgradeSchedule'],
        pulumi.decodeString,
      ),
      postStartupScript: pulumi.decodeOptionalInput(
        map['postStartupScript'],
        pulumi.decodeString,
      ),
      postStartupScriptBehavior: pulumi.decodeEnumOptionalInput(
        map['postStartupScriptBehavior'],
        RuntimeSoftwareConfigPostStartupScriptBehavior.fromValue,
      ),
    );
  }
}
