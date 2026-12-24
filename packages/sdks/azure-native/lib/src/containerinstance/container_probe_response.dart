// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_exec_response.dart';
import 'container_http_get_response.dart';

/// The container probe, for liveness or readiness
class const ContainerProbeResponse({
  /// The execution command to probe
  final pulumi.Input<ContainerExecResponse?>? exec,

  /// The failure threshold.
  final pulumi.Input<int?>? failureThreshold,

  /// The Http Get settings to probe
  final pulumi.Input<ContainerHttpGetResponse?>? httpGet,

  /// The initial delay seconds.
  final pulumi.Input<int?>? initialDelaySeconds,

  /// The period seconds.
  final pulumi.Input<int?>? periodSeconds,

  /// The success threshold.
  final pulumi.Input<int?>? successThreshold,

  /// The timeout seconds.
  final pulumi.Input<int?>? timeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exec':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerExecResponse,
            Map<String, dynamic>
          >(exec, (value) => value.toMap()),
      'failureThreshold': ?failureThreshold,
      'httpGet':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerHttpGetResponse,
            Map<String, dynamic>
          >(httpGet, (value) => value.toMap()),
      'initialDelaySeconds': ?initialDelaySeconds,
      'periodSeconds': ?periodSeconds,
      'successThreshold': ?successThreshold,
      'timeoutSeconds': ?timeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exec: pulumi.decodeOptionalObjectInput(
        map['exec'],
        ContainerExecResponse.fromMap,
      ),
      failureThreshold: pulumi.decodeOptionalInput(
        map['failureThreshold'],
        pulumi.decodeInt,
      ),
      httpGet: pulumi.decodeOptionalObjectInput(
        map['httpGet'],
        ContainerHttpGetResponse.fromMap,
      ),
      initialDelaySeconds: pulumi.decodeOptionalInput(
        map['initialDelaySeconds'],
        pulumi.decodeInt,
      ),
      periodSeconds: pulumi.decodeOptionalInput(
        map['periodSeconds'],
        pulumi.decodeInt,
      ),
      successThreshold: pulumi.decodeOptionalInput(
        map['successThreshold'],
        pulumi.decodeInt,
      ),
      timeoutSeconds: pulumi.decodeOptionalInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
