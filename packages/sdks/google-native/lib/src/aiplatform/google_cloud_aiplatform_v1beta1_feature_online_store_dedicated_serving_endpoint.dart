// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_private_service_connect_config.dart';

/// The dedicated serving endpoint for this FeatureOnlineStore. Only need to set when you choose Optimized storage type or enable EmbeddingManagement. Will use public endpoint by default.
class const GoogleCloudAiplatformV1beta1FeatureOnlineStoreDedicatedServingEndpoint({
  /// Optional. Private service connect config. If PrivateServiceConnectConfig.enable_private_service_connect set to true, customers will use private service connection to send request. Otherwise, the connection will set to public endpoint.
  final pulumi.Input<GoogleCloudAiplatformV1beta1PrivateServiceConnectConfig?>?
  privateServiceConnectConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateServiceConnectConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1PrivateServiceConnectConfig,
            Map<String, dynamic>
          >(privateServiceConnectConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateServiceConnectConfig: pulumi.decodeOptionalObjectInput(
        map['privateServiceConnectConfig'],
        GoogleCloudAiplatformV1beta1PrivateServiceConnectConfig.fromMap,
      ),
    );
  }
}
