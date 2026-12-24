// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_reasoning_engine_spec_deployment_spec_keep_alive_probe_http_get.dart';

class const AiReasoningEngineSpecDeploymentSpecKeepAliveProbe({
  /// Specifies the HTTP GET configuration for the probe.
  /// Structure is documented below.
  final pulumi.Input<AiReasoningEngineSpecDeploymentSpecKeepAliveProbeHttpGet?>?
  httpGet,

  /// Optional. Specifies the maximum duration (in seconds) to keep the instance alive via this probe. Can be a maximum of 3600 seconds (1 hour).
  final pulumi.Input<int?>? maxSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpGet':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineSpecDeploymentSpecKeepAliveProbeHttpGet,
            Map<String, dynamic>
          >(httpGet, (value) => value.toMap()),
      'maxSeconds': ?maxSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpGet: pulumi.decodeOptionalObjectInput(
        map['httpGet'],
        AiReasoningEngineSpecDeploymentSpecKeepAliveProbeHttpGet.fromMap,
      ),
      maxSeconds: pulumi.decodeOptionalInput(
        map['maxSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
