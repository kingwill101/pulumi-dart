// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_template_spec_container_readiness_probe_grpc.dart';
import 'service_template_spec_container_readiness_probe_http_get.dart';

class const ServiceTemplateSpecContainerReadinessProbe({
  /// Minimum consecutive failures for the probe to be considered failed after
  /// having succeeded. Defaults to 3.
  final pulumi.Input<int?>? failureThreshold,

  /// GRPC specifies an action involving a GRPC port.
  /// Structure is documented below.
  final pulumi.Input<ServiceTemplateSpecContainerReadinessProbeGrpc?>? grpc,

  /// HttpGet specifies the http request to perform.
  /// Structure is documented below.
  final pulumi.Input<ServiceTemplateSpecContainerReadinessProbeHttpGet?>?
  httpGet,

  /// How often (in seconds) to perform the probe.
  /// Default to 10 seconds.
  final pulumi.Input<int?>? periodSeconds,

  /// Minimum consecutive successes for the probe to be considered successful after having failed.
  /// Defaults to 2.
  final pulumi.Input<int?>? successThreshold,

  /// Number of seconds after which the probe times out.
  /// Defaults to 1 second. Must be smaller than period_seconds.
  final pulumi.Input<int?>? timeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureThreshold': ?failureThreshold,
      'grpc':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTemplateSpecContainerReadinessProbeGrpc,
            Map<String, dynamic>
          >(grpc, (value) => value.toMap()),
      'httpGet':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTemplateSpecContainerReadinessProbeHttpGet,
            Map<String, dynamic>
          >(httpGet, (value) => value.toMap()),
      'periodSeconds': ?periodSeconds,
      'successThreshold': ?successThreshold,
      'timeoutSeconds': ?timeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureThreshold: pulumi.decodeOptionalInput(
        map['failureThreshold'],
        pulumi.decodeInt,
      ),
      grpc: pulumi.decodeOptionalObjectInput(
        map['grpc'],
        ServiceTemplateSpecContainerReadinessProbeGrpc.fromMap,
      ),
      httpGet: pulumi.decodeOptionalObjectInput(
        map['httpGet'],
        ServiceTemplateSpecContainerReadinessProbeHttpGet.fromMap,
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
