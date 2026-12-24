// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1_feature_online_store_bigtable_auto_scaling.dart';

class const GoogleCloudAiplatformV1FeatureOnlineStoreBigtable({
  /// Autoscaling config applied to Bigtable Instance.
  required final pulumi.Input<
    GoogleCloudAiplatformV1FeatureOnlineStoreBigtableAutoScaling
  >
  autoScaling,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoScaling':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1FeatureOnlineStoreBigtableAutoScaling,
            Map<String, dynamic>
          >(autoScaling, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoScaling: pulumi.decodeObjectInput(
        map['autoScaling'],
        GoogleCloudAiplatformV1FeatureOnlineStoreBigtableAutoScaling.fromMap,
      ),
    );
  }
}
