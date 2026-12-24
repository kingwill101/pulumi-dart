import 'package:pulumi/pulumi.dart' as pulumi;

import 'exec_action_response.dart';
import 'httpget_action_response.dart';
import 'tcpsocket_action_response.dart';

/// Probe describes a health check to be performed against an App Instance to determine whether it is alive or ready to receive traffic.
class ProbeResponse {
  /// Indicate whether the probe is disabled.
  final pulumi.Input<bool> disableProbe;

  /// Minimum consecutive failures for the probe to be considered failed after having succeeded. Minimum value is 1.
  final pulumi.Input<int?>? failureThreshold;

  /// Number of seconds after the App Instance has started before probes are initiated. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
  final pulumi.Input<int?>? initialDelaySeconds;

  /// How often (in seconds) to perform the probe. Minimum value is 1.
  final pulumi.Input<int?>? periodSeconds;

  /// The action of the probe.
  final pulumi.Input<dynamic>? probeAction;

  /// Minimum consecutive successes for the probe to be considered successful after having failed. Must be 1 for liveness and startup. Minimum value is 1.
  final pulumi.Input<int?>? successThreshold;

  /// Number of seconds after which the probe times out. Minimum value is 1.
  final pulumi.Input<int?>? timeoutSeconds;

  /// Creates a new [ProbeResponse].
  /// [disableProbe] Indicate whether the probe is disabled.
  /// [failureThreshold] Minimum consecutive failures for the probe to be considered failed after having succeeded. Minimum value is 1.
  /// [initialDelaySeconds] Number of seconds after the App Instance has started before probes are initiated. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
  /// [periodSeconds] How often (in seconds) to perform the probe. Minimum value is 1.
  /// [probeAction] The action of the probe.
  /// [successThreshold] Minimum consecutive successes for the probe to be considered successful after having failed. Must be 1 for liveness and startup. Minimum value is 1.
  /// [timeoutSeconds] Number of seconds after which the probe times out. Minimum value is 1.
  new({
    pulumi.Input<bool>? disableProbe,
    this.failureThreshold,
    this.initialDelaySeconds,
    this.periodSeconds,
    this.probeAction,
    this.successThreshold,
    this.timeoutSeconds,
  }) : disableProbe = disableProbe ?? pulumi.Input.fromValue(false);

  /// Typed view of [probeAction].
  pulumi.Output<ProbeResponseProbeActionUnion?>? get probeActionValue =>
      switch (probeAction) {
        null => null,
        final input => pulumi.decodeUnionInput<ProbeResponseProbeActionUnion?>(
          input,
          (value) => value == null
              ? null
              : ProbeResponseProbeActionUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableProbe': disableProbe,
      'failureThreshold': ?failureThreshold,
      'initialDelaySeconds': ?initialDelaySeconds,
      'periodSeconds': ?periodSeconds,
      'probeAction': ?probeAction,
      'successThreshold': ?successThreshold,
      'timeoutSeconds': ?timeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableProbe: pulumi.decodeInput(map['disableProbe'], pulumi.decodeBool),
      failureThreshold: pulumi.decodeOptionalInput(
        map['failureThreshold'],
        pulumi.decodeInt,
      ),
      initialDelaySeconds: pulumi.decodeOptionalInput(
        map['initialDelaySeconds'],
        pulumi.decodeInt,
      ),
      periodSeconds: pulumi.decodeOptionalInput(
        map['periodSeconds'],
        pulumi.decodeInt,
      ),
      probeAction: pulumi.decodeOptionalInput(
        map['probeAction'],
        (value) => value,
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

/// Typed variants selected by the 'type' wire property.
sealed class ProbeResponseProbeActionUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ProbeResponseProbeActionUnion item => item,
    ExecActionResponse item =>
      ProbeResponseProbeActionUnionAsExecActionResponse(item),
    HTTPGetActionResponse item =>
      ProbeResponseProbeActionUnionAsHTTPGetActionResponse(item),
    TCPSocketActionResponse item =>
      ProbeResponseProbeActionUnionAsTCPSocketActionResponse(item),
    Map map => pulumi.decodeObject(map, ProbeResponseProbeActionUnion.fromMap),
    _ => throw FormatException('Invalid ProbeResponseProbeActionUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'ExecAction' => ProbeResponseProbeActionUnionAsExecActionResponse(
      ExecActionResponse.fromMap(map),
    ),
    'HTTPGetAction' => ProbeResponseProbeActionUnionAsHTTPGetActionResponse(
      HTTPGetActionResponse.fromMap(map),
    ),
    'TCPSocketAction' => ProbeResponseProbeActionUnionAsTCPSocketActionResponse(
      TCPSocketActionResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ProbeResponseProbeActionUnion discriminator',
    ),
  };
}

final class const ProbeResponseProbeActionUnionAsExecActionResponse(
  final ExecActionResponse value,
) extends ProbeResponseProbeActionUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ExecAction', ...value.toMap()};
}

final class const ProbeResponseProbeActionUnionAsHTTPGetActionResponse(
  final HTTPGetActionResponse value,
) extends ProbeResponseProbeActionUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HTTPGetAction', ...value.toMap()};
}

final class const ProbeResponseProbeActionUnionAsTCPSocketActionResponse(
  final TCPSocketActionResponse value,
) extends ProbeResponseProbeActionUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TCPSocketAction', ...value.toMap()};
}
