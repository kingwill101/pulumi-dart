// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_private_service_connect_config_response.dart';

/// The dedicated serving endpoint for this FeatureOnlineStore. Only need to set when you choose Optimized storage type or enable EmbeddingManagement. Will use public endpoint by default.
class const GoogleCloudAiplatformV1beta1FeatureOnlineStoreDedicatedServingEndpointResponse({
  /// Optional. Private service connect config. If PrivateServiceConnectConfig.enable_private_service_connect set to true, customers will use private service connection to send request. Otherwise, the connection will set to public endpoint.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1PrivateServiceConnectConfigResponse
  >
  privateServiceConnectConfig,

  /// This field will be populated with the domain name to use for this FeatureOnlineStore
  required final pulumi.Input<String> publicEndpointDomainName,

  /// The name of the service attachment resource. Populated if private service connect is enabled and after FeatureViewSync is created.
  required final pulumi.Input<String> serviceAttachment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateServiceConnectConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1PrivateServiceConnectConfigResponse,
            Map<String, dynamic>
          >(privateServiceConnectConfig, (value) => value.toMap()),
      'publicEndpointDomainName': publicEndpointDomainName,
      'serviceAttachment': serviceAttachment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateServiceConnectConfig: pulumi.decodeObjectInput(
        map['privateServiceConnectConfig'],
        GoogleCloudAiplatformV1beta1PrivateServiceConnectConfigResponse.fromMap,
      ),
      publicEndpointDomainName: pulumi.decodeInput(
        map['publicEndpointDomainName'],
        pulumi.decodeString,
      ),
      serviceAttachment: pulumi.decodeInput(
        map['serviceAttachment'],
        pulumi.decodeString,
      ),
    );
  }
}
