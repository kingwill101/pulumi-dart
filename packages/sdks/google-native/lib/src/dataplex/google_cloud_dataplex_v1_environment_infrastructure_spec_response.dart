// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_environment_infrastructure_spec_compute_resources_response.dart';
import 'google_cloud_dataplex_v1_environment_infrastructure_spec_os_image_runtime_response.dart';

/// Configuration for the underlying infrastructure used to run workloads.
class const GoogleCloudDataplexV1EnvironmentInfrastructureSpecResponse({
  /// Optional. Compute resources needed for analyze interactive workloads.
  required final pulumi.Input<
    GoogleCloudDataplexV1EnvironmentInfrastructureSpecComputeResourcesResponse
  >
  compute,

  /// Software Runtime Configuration for analyze interactive workloads.
  required final pulumi.Input<
    GoogleCloudDataplexV1EnvironmentInfrastructureSpecOsImageRuntimeResponse
  >
  osImage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compute':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1EnvironmentInfrastructureSpecComputeResourcesResponse,
            Map<String, dynamic>
          >(compute, (value) => value.toMap()),
      'osImage':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1EnvironmentInfrastructureSpecOsImageRuntimeResponse,
            Map<String, dynamic>
          >(osImage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compute: pulumi.decodeObjectInput(
        map['compute'],
        GoogleCloudDataplexV1EnvironmentInfrastructureSpecComputeResourcesResponse
            .fromMap,
      ),
      osImage: pulumi.decodeObjectInput(
        map['osImage'],
        GoogleCloudDataplexV1EnvironmentInfrastructureSpecOsImageRuntimeResponse
            .fromMap,
      ),
    );
  }
}
