// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_featurestore_online_serving_config_scaling_response.dart';

/// OnlineServingConfig specifies the details for provisioning online serving resources.
class const GoogleCloudAiplatformV1beta1FeaturestoreOnlineServingConfigResponse({
  /// The number of nodes for the online store. The number of nodes doesn't scale automatically, but you can manually update the number of nodes. If set to 0, the featurestore will not have an online store and cannot be used for online serving.
  required final pulumi.Input<int> fixedNodeCount,

  /// Online serving scaling configuration. Only one of `fixed_node_count` and `scaling` can be set. Setting one will reset the other.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1FeaturestoreOnlineServingConfigScalingResponse
  >
  scaling,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fixedNodeCount': fixedNodeCount,
      'scaling':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1FeaturestoreOnlineServingConfigScalingResponse,
            Map<String, dynamic>
          >(scaling, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fixedNodeCount: pulumi.decodeInput(
        map['fixedNodeCount'],
        pulumi.decodeInt,
      ),
      scaling: pulumi.decodeObjectInput(
        map['scaling'],
        GoogleCloudAiplatformV1beta1FeaturestoreOnlineServingConfigScalingResponse
            .fromMap,
      ),
    );
  }
}
