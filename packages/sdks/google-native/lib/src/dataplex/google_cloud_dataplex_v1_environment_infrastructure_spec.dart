// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_environment_infrastructure_spec_compute_resources.dart';
import 'google_cloud_dataplex_v1_environment_infrastructure_spec_os_image_runtime.dart';

/// Configuration for the underlying infrastructure used to run workloads.
class const GoogleCloudDataplexV1EnvironmentInfrastructureSpec({
  /// Optional. Compute resources needed for analyze interactive workloads.
  final pulumi.Input<
    GoogleCloudDataplexV1EnvironmentInfrastructureSpecComputeResources?
  >?
  compute,

  /// Software Runtime Configuration for analyze interactive workloads.
  required final pulumi.Input<
    GoogleCloudDataplexV1EnvironmentInfrastructureSpecOsImageRuntime
  >
  osImage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compute':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1EnvironmentInfrastructureSpecComputeResources,
            Map<String, dynamic>
          >(compute, (value) => value.toMap()),
      'osImage':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1EnvironmentInfrastructureSpecOsImageRuntime,
            Map<String, dynamic>
          >(osImage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compute: pulumi.decodeOptionalObjectInput(
        map['compute'],
        GoogleCloudDataplexV1EnvironmentInfrastructureSpecComputeResources
            .fromMap,
      ),
      osImage: pulumi.decodeObjectInput(
        map['osImage'],
        GoogleCloudDataplexV1EnvironmentInfrastructureSpecOsImageRuntime
            .fromMap,
      ),
    );
  }
}
