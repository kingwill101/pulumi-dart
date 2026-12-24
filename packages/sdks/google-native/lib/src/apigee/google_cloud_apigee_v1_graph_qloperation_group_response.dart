// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_graph_qloperation_config_response.dart';

/// List of graphQL operation configuration details associated with Apigee API proxies or remote services. Remote services are non-Apigee proxies, such as Istio-Envoy.
class const GoogleCloudApigeeV1GraphQLOperationGroupResponse({
  /// Flag that specifies whether the configuration is for Apigee API proxy or a remote service. Valid values include `proxy` or `remoteservice`. Defaults to `proxy`. Set to `proxy` when Apigee API proxies are associated with the API product. Set to `remoteservice` when non-Apigee proxies like Istio-Envoy are associated with the API product.
  required final pulumi.Input<String> operationConfigType,

  /// List of operation configurations for either Apigee API proxies or other remote services that are associated with this API product.
  required final pulumi.Input<
    List<GoogleCloudApigeeV1GraphQLOperationConfigResponse>
  >
  operationConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operationConfigType': operationConfigType,
      'operationConfigs':
          pulumi.Input.mapInputValue<
            List<GoogleCloudApigeeV1GraphQLOperationConfigResponse>,
            List<Map<String, dynamic>>
          >(
            operationConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudApigeeV1GraphQLOperationConfigResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operationConfigType: pulumi.decodeInput(
        map['operationConfigType'],
        pulumi.decodeString,
      ),
      operationConfigs: pulumi.decodeInput(
        map['operationConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1GraphQLOperationConfigResponse.fromMap,
        ),
      ),
    );
  }
}
