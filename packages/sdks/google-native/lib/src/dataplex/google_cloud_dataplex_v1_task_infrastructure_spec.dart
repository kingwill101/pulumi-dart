// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_task_infrastructure_spec_batch_compute_resources.dart';
import 'google_cloud_dataplex_v1_task_infrastructure_spec_container_image_runtime.dart';
import 'google_cloud_dataplex_v1_task_infrastructure_spec_vpc_network.dart';

/// Configuration for the underlying infrastructure used to run workloads.
class const GoogleCloudDataplexV1TaskInfrastructureSpec({
  /// Compute resources needed for a Task when using Dataproc Serverless.
  final pulumi.Input<
    GoogleCloudDataplexV1TaskInfrastructureSpecBatchComputeResources?
  >?
  batch,

  /// Container Image Runtime Configuration.
  final pulumi.Input<
    GoogleCloudDataplexV1TaskInfrastructureSpecContainerImageRuntime?
  >?
  containerImage,

  /// Vpc network.
  final pulumi.Input<GoogleCloudDataplexV1TaskInfrastructureSpecVpcNetwork?>?
  vpcNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batch':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1TaskInfrastructureSpecBatchComputeResources,
            Map<String, dynamic>
          >(batch, (value) => value.toMap()),
      'containerImage':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1TaskInfrastructureSpecContainerImageRuntime,
            Map<String, dynamic>
          >(containerImage, (value) => value.toMap()),
      'vpcNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1TaskInfrastructureSpecVpcNetwork,
            Map<String, dynamic>
          >(vpcNetwork, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batch: pulumi.decodeOptionalObjectInput(
        map['batch'],
        GoogleCloudDataplexV1TaskInfrastructureSpecBatchComputeResources
            .fromMap,
      ),
      containerImage: pulumi.decodeOptionalObjectInput(
        map['containerImage'],
        GoogleCloudDataplexV1TaskInfrastructureSpecContainerImageRuntime
            .fromMap,
      ),
      vpcNetwork: pulumi.decodeOptionalObjectInput(
        map['vpcNetwork'],
        GoogleCloudDataplexV1TaskInfrastructureSpecVpcNetwork.fromMap,
      ),
    );
  }
}
