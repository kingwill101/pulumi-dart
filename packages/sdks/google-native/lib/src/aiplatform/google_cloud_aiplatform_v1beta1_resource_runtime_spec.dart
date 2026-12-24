// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_ray_spec.dart';
import 'google_cloud_aiplatform_v1beta1_service_account_spec.dart';

/// Configuration for the runtime on a PersistentResource instance, including but not limited to: * Service accounts used to run the workloads. * Whether to make it a dedicated Ray Cluster.
class const GoogleCloudAiplatformV1beta1ResourceRuntimeSpec({
  /// Optional. Ray cluster configuration. Required when creating a dedicated RayCluster on the PersistentResource.
  final pulumi.Input<GoogleCloudAiplatformV1beta1RaySpec?>? raySpec,

  /// Optional. Configure the use of workload identity on the PersistentResource
  final pulumi.Input<GoogleCloudAiplatformV1beta1ServiceAccountSpec?>?
  serviceAccountSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'raySpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1RaySpec,
            Map<String, dynamic>
          >(raySpec, (value) => value.toMap()),
      'serviceAccountSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1ServiceAccountSpec,
            Map<String, dynamic>
          >(serviceAccountSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      raySpec: pulumi.decodeOptionalObjectInput(
        map['raySpec'],
        GoogleCloudAiplatformV1beta1RaySpec.fromMap,
      ),
      serviceAccountSpec: pulumi.decodeOptionalObjectInput(
        map['serviceAccountSpec'],
        GoogleCloudAiplatformV1beta1ServiceAccountSpec.fromMap,
      ),
    );
  }
}
