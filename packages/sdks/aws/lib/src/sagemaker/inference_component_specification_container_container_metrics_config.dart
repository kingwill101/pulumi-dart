// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inference_component_specification_container_container_metrics_config_metrics_endpoint.dart';

class const InferenceComponentSpecificationContainerContainerMetricsConfig({
  /// Metrics endpoint configuration. See `metricsEndpoint` Block.
  final pulumi.Input<
    InferenceComponentSpecificationContainerContainerMetricsConfigMetricsEndpoint?
  >?
  metricsEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricsEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            InferenceComponentSpecificationContainerContainerMetricsConfigMetricsEndpoint,
            Map<String, dynamic>
          >(metricsEndpoint, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricsEndpoint: pulumi.decodeOptionalObjectInput(
        map['metricsEndpoint'],
        InferenceComponentSpecificationContainerContainerMetricsConfigMetricsEndpoint
            .fromMap,
      ),
    );
  }
}
