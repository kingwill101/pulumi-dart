// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_feature_online_store_dedicated_serving_endpoint_private_service_connect_config.dart';

class const AiFeatureOnlineStoreDedicatedServingEndpoint({
  /// Private service connect config.
  /// Structure is documented below.
  final pulumi.Input<
    AiFeatureOnlineStoreDedicatedServingEndpointPrivateServiceConnectConfig?
  >?
  privateServiceConnectConfig,

  /// (Output)
  /// Domain name to use for this FeatureOnlineStore
  final pulumi.Input<String?>? publicEndpointDomainName,

  /// (Output)
  /// Name of the service attachment resource. Applicable only if private service connect is enabled and after FeatureViewSync is created.
  final pulumi.Input<String?>? serviceAttachment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateServiceConnectConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiFeatureOnlineStoreDedicatedServingEndpointPrivateServiceConnectConfig,
            Map<String, dynamic>
          >(privateServiceConnectConfig, (value) => value.toMap()),
      'publicEndpointDomainName': ?publicEndpointDomainName,
      'serviceAttachment': ?serviceAttachment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateServiceConnectConfig: pulumi.decodeOptionalObjectInput(
        map['privateServiceConnectConfig'],
        AiFeatureOnlineStoreDedicatedServingEndpointPrivateServiceConnectConfig
            .fromMap,
      ),
      publicEndpointDomainName: pulumi.decodeOptionalInput(
        map['publicEndpointDomainName'],
        pulumi.decodeString,
      ),
      serviceAttachment: pulumi.decodeOptionalInput(
        map['serviceAttachment'],
        pulumi.decodeString,
      ),
    );
  }
}
