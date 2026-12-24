// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_probe_exec_action_response.dart';

/// Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
class const GoogleCloudAiplatformV1beta1ProbeResponse({
  /// Exec specifies the action to take.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1ProbeExecActionResponse
  >
  exec,

  /// How often (in seconds) to perform the probe. Default to 10 seconds. Minimum value is 1. Must be less than timeout_seconds. Maps to Kubernetes probe argument 'periodSeconds'.
  required final pulumi.Input<int> periodSeconds,

  /// Number of seconds after which the probe times out. Defaults to 1 second. Minimum value is 1. Must be greater or equal to period_seconds. Maps to Kubernetes probe argument 'timeoutSeconds'.
  required final pulumi.Input<int> timeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1ProbeExecActionResponse,
            Map<String, dynamic>
          >(exec, (value) => value.toMap()),
      'periodSeconds': periodSeconds,
      'timeoutSeconds': timeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exec: pulumi.decodeObjectInput(
        map['exec'],
        GoogleCloudAiplatformV1beta1ProbeExecActionResponse.fromMap,
      ),
      periodSeconds: pulumi.decodeInput(map['periodSeconds'], pulumi.decodeInt),
      timeoutSeconds: pulumi.decodeInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
