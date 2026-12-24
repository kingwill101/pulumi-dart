// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_task_infrastructure_spec_batch_compute_resources_response.dart';
import 'google_cloud_dataplex_v1_task_infrastructure_spec_container_image_runtime_response.dart';
import 'google_cloud_dataplex_v1_task_infrastructure_spec_vpc_network_response.dart';

/// Configuration for the underlying infrastructure used to run workloads.
class const GoogleCloudDataplexV1TaskInfrastructureSpecResponse({
  /// Compute resources needed for a Task when using Dataproc Serverless.
  required final pulumi.Input<
    GoogleCloudDataplexV1TaskInfrastructureSpecBatchComputeResourcesResponse
  >
  batch,

  /// Container Image Runtime Configuration.
  required final pulumi.Input<
    GoogleCloudDataplexV1TaskInfrastructureSpecContainerImageRuntimeResponse
  >
  containerImage,

  /// Vpc network.
  required final pulumi.Input<
    GoogleCloudDataplexV1TaskInfrastructureSpecVpcNetworkResponse
  >
  vpcNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batch':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1TaskInfrastructureSpecBatchComputeResourcesResponse,
            Map<String, dynamic>
          >(batch, (value) => value.toMap()),
      'containerImage':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1TaskInfrastructureSpecContainerImageRuntimeResponse,
            Map<String, dynamic>
          >(containerImage, (value) => value.toMap()),
      'vpcNetwork':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1TaskInfrastructureSpecVpcNetworkResponse,
            Map<String, dynamic>
          >(vpcNetwork, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batch: pulumi.decodeObjectInput(
        map['batch'],
        GoogleCloudDataplexV1TaskInfrastructureSpecBatchComputeResourcesResponse
            .fromMap,
      ),
      containerImage: pulumi.decodeObjectInput(
        map['containerImage'],
        GoogleCloudDataplexV1TaskInfrastructureSpecContainerImageRuntimeResponse
            .fromMap,
      ),
      vpcNetwork: pulumi.decodeObjectInput(
        map['vpcNetwork'],
        GoogleCloudDataplexV1TaskInfrastructureSpecVpcNetworkResponse.fromMap,
      ),
    );
  }
}
