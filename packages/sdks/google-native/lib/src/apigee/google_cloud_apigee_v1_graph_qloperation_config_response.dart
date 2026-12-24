// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_attribute_response.dart';
import 'google_cloud_apigee_v1_graph_qloperation_response.dart';
import 'google_cloud_apigee_v1_quota_response.dart';

/// Binds the resources in a proxy or remote service with the GraphQL operation and its associated quota enforcement.
class const GoogleCloudApigeeV1GraphQLOperationConfigResponse({
  /// Name of the API proxy endpoint or remote service with which the GraphQL operation and quota are associated.
  required final pulumi.Input<String> apiSource,

  /// Custom attributes associated with the operation.
  required final pulumi.Input<List<GoogleCloudApigeeV1AttributeResponse>>
  attributes,

  /// List of GraphQL name/operation type pairs for the proxy or remote service to which quota will be applied. If only operation types are specified, the quota will be applied to all GraphQL requests irrespective of the GraphQL name. **Note**: Currently, you can specify only a single GraphQLOperation. Specifying more than one will cause the operation to fail.
  required final pulumi.Input<List<GoogleCloudApigeeV1GraphQLOperationResponse>>
  operations,

  /// Quota parameters to be enforced for the resources, methods, and API source combination. If none are specified, quota enforcement will not be done.
  required final pulumi.Input<GoogleCloudApigeeV1QuotaResponse> quota,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiSource': apiSource,
      'attributes':
          pulumi.Input.mapInputValue<
            List<GoogleCloudApigeeV1AttributeResponse>,
            List<Map<String, dynamic>>
          >(
            attributes,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudApigeeV1AttributeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'operations':
          pulumi.Input.mapInputValue<
            List<GoogleCloudApigeeV1GraphQLOperationResponse>,
            List<Map<String, dynamic>>
          >(
            operations,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudApigeeV1GraphQLOperationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'quota':
          pulumi.Input.mapInputValue<
            GoogleCloudApigeeV1QuotaResponse,
            Map<String, dynamic>
          >(quota, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiSource: pulumi.decodeInput(map['apiSource'], pulumi.decodeString),
      attributes: pulumi.decodeInput(
        map['attributes'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1AttributeResponse.fromMap,
        ),
      ),
      operations: pulumi.decodeInput(
        map['operations'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1GraphQLOperationResponse.fromMap,
        ),
      ),
      quota: pulumi.decodeObjectInput(
        map['quota'],
        GoogleCloudApigeeV1QuotaResponse.fromMap,
      ),
    );
  }
}
