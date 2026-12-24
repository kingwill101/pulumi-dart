// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_template_spec_container_readiness_probe_grpc.dart';
import 'get_service_template_spec_container_readiness_probe_http_get.dart';

class const GetServiceTemplateSpecContainerReadinessProbe({
  /// Minimum consecutive failures for the probe to be considered failed after
  /// having succeeded. Defaults to 3.
  required final pulumi.Input<int> failureThreshold,

  /// GRPC specifies an action involving a GRPC port.
  required final pulumi.Input<
    List<GetServiceTemplateSpecContainerReadinessProbeGrpc>
  >
  grpcs,

  /// HttpGet specifies the http request to perform.
  required final pulumi.Input<
    List<GetServiceTemplateSpecContainerReadinessProbeHttpGet>
  >
  httpGets,

  /// How often (in seconds) to perform the probe.
  /// Default to 10 seconds.
  required final pulumi.Input<int> periodSeconds,

  /// Minimum consecutive successes for the probe to be considered successful after having failed.
  /// Defaults to 2.
  required final pulumi.Input<int> successThreshold,

  /// Number of seconds after which the probe times out.
  /// Defaults to 1 second. Must be smaller than period_seconds.
  required final pulumi.Input<int> timeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureThreshold': failureThreshold,
      'grpcs':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateSpecContainerReadinessProbeGrpc>,
            List<Map<String, dynamic>>
          >(
            grpcs,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateSpecContainerReadinessProbeGrpc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'httpGets':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateSpecContainerReadinessProbeHttpGet>,
            List<Map<String, dynamic>>
          >(
            httpGets,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateSpecContainerReadinessProbeHttpGet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'periodSeconds': periodSeconds,
      'successThreshold': successThreshold,
      'timeoutSeconds': timeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureThreshold: pulumi.decodeInput(
        map['failureThreshold'],
        pulumi.decodeInt,
      ),
      grpcs: pulumi.decodeInput(
        map['grpcs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateSpecContainerReadinessProbeGrpc.fromMap,
        ),
      ),
      httpGets: pulumi.decodeInput(
        map['httpGets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateSpecContainerReadinessProbeHttpGet.fromMap,
        ),
      ),
      periodSeconds: pulumi.decodeInput(map['periodSeconds'], pulumi.decodeInt),
      successThreshold: pulumi.decodeInput(
        map['successThreshold'],
        pulumi.decodeInt,
      ),
      timeoutSeconds: pulumi.decodeInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
