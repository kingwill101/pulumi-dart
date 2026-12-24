// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_container_readiness_probe_http_get.dart';

class const GroupContainerReadinessProbe({
  /// Commands to be run to validate container readiness. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? execs,

  /// How many times to try the probe before restarting the container (liveness probe) or marking the container as unhealthy (readiness probe). Changing this forces a new resource to be created.
  final pulumi.Input<int?>? failureThreshold,

  /// The definition of the httpGet for this container as documented in the `httpGet` block below. Changing this forces a new resource to be created.
  final pulumi.Input<List<GroupContainerReadinessProbeHttpGet>?>? httpGets,

  /// Number of seconds after the container has started before liveness or readiness probes are initiated. Changing this forces a new resource to be created.
  final pulumi.Input<int?>? initialDelaySeconds,

  /// How often (in seconds) to perform the probe. Changing this forces a new resource to be created.
  final pulumi.Input<int?>? periodSeconds,

  /// Minimum consecutive successes for the probe to be considered successful after having failed. Changing this forces a new resource to be created.
  final pulumi.Input<int?>? successThreshold,

  /// Number of seconds after which the probe times out. Changing this forces a new resource to be created.
  final pulumi.Input<int?>? timeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'execs': ?execs,
      'failureThreshold': ?failureThreshold,
      'httpGets':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupContainerReadinessProbeHttpGet>,
            List<Map<String, dynamic>>
          >(
            httpGets,
            (value) =>
                pulumi.Input.encodeList<
                  GroupContainerReadinessProbeHttpGet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'initialDelaySeconds': ?initialDelaySeconds,
      'periodSeconds': ?periodSeconds,
      'successThreshold': ?successThreshold,
      'timeoutSeconds': ?timeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      execs: pulumi.decodeOptionalInput(
        map['execs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      failureThreshold: pulumi.decodeOptionalInput(
        map['failureThreshold'],
        pulumi.decodeInt,
      ),
      httpGets: pulumi.decodeOptionalInput(
        map['httpGets'],
        (value) => pulumi.decodeObjectList(
          value,
          GroupContainerReadinessProbeHttpGet.fromMap,
        ),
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
