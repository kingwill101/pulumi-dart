// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_pipeline_serial_pipeline_stage_strategy_canary_runtime_config_kubernetes_gateway_service_mesh.dart';
import 'delivery_pipeline_serial_pipeline_stage_strategy_canary_runtime_config_kubernetes_service_networking.dart';

class const DeliveryPipelineSerialPipelineStageStrategyCanaryRuntimeConfigKubernetes({
  /// Kubernetes Gateway API service mesh configuration.
  final pulumi.Input<
    DeliveryPipelineSerialPipelineStageStrategyCanaryRuntimeConfigKubernetesGatewayServiceMesh?
  >?
  gatewayServiceMesh,

  /// Kubernetes Service networking configuration.
  final pulumi.Input<
    DeliveryPipelineSerialPipelineStageStrategyCanaryRuntimeConfigKubernetesServiceNetworking?
  >?
  serviceNetworking,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gatewayServiceMesh':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyCanaryRuntimeConfigKubernetesGatewayServiceMesh,
            Map<String, dynamic>
          >(gatewayServiceMesh, (value) => value.toMap()),
      'serviceNetworking':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyCanaryRuntimeConfigKubernetesServiceNetworking,
            Map<String, dynamic>
          >(serviceNetworking, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gatewayServiceMesh: pulumi.decodeOptionalObjectInput(
        map['gatewayServiceMesh'],
        DeliveryPipelineSerialPipelineStageStrategyCanaryRuntimeConfigKubernetesGatewayServiceMesh
            .fromMap,
      ),
      serviceNetworking: pulumi.decodeOptionalObjectInput(
        map['serviceNetworking'],
        DeliveryPipelineSerialPipelineStageStrategyCanaryRuntimeConfigKubernetesServiceNetworking
            .fromMap,
      ),
    );
  }
}
