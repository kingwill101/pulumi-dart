// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_exec.dart';
import 'container_http_get.dart';

/// The container probe, for liveness or readiness
class const ContainerProbe({
  /// The execution command to probe
  final pulumi.Input<ContainerExec?>? exec,

  /// The failure threshold.
  final pulumi.Input<int?>? failureThreshold,

  /// The Http Get settings to probe
  final pulumi.Input<ContainerHttpGet?>? httpGet,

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
            ContainerExec,
            Map<String, dynamic>
          >(exec, (value) => value.toMap()),
      'failureThreshold': ?failureThreshold,
      'httpGet':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerHttpGet,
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
        ContainerExec.fromMap,
      ),
      failureThreshold: pulumi.decodeOptionalInput(
        map['failureThreshold'],
        pulumi.decodeInt,
      ),
      httpGet: pulumi.decodeOptionalObjectInput(
        map['httpGet'],
        ContainerHttpGet.fromMap,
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
