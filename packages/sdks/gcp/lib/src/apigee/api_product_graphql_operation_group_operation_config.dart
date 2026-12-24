// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_product_graphql_operation_group_operation_config_attribute.dart';
import 'api_product_graphql_operation_group_operation_config_operation.dart';
import 'api_product_graphql_operation_group_operation_config_quota.dart';

class const ApiProductGraphqlOperationGroupOperationConfig({
  /// Required. Name of the API proxy with which the gRPC operation and quota are associated.
  final pulumi.Input<String?>? apiSource,

  /// Custom attributes associated with the operation.
  /// Structure is documented below.
  final pulumi.Input<
    List<ApiProductGraphqlOperationGroupOperationConfigAttribute>?
  >?
  attributes,

  /// Required. List of GraphQL name/operation type pairs for the proxy or remote service to which quota will be applied. If only operation types are specified, the quota will be applied to all GraphQL requests irrespective of the GraphQL name.
  /// Note: Currently, you can specify only a single GraphQLOperation. Specifying more than one will cause the operation to fail.
  /// Structure is documented below.
  final pulumi.Input<
    List<ApiProductGraphqlOperationGroupOperationConfigOperation>?
  >?
  operations,

  /// Quota parameters to be enforced for the resources, methods, and API source combination. If none are specified, quota enforcement will not be done.
  /// Structure is documented below.
  final pulumi.Input<ApiProductGraphqlOperationGroupOperationConfigQuota?>?
  quota,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiSource': ?apiSource,
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiProductGraphqlOperationGroupOperationConfigAttribute>,
            List<Map<String, dynamic>>
          >(
            attributes,
            (value) =>
                pulumi.Input.encodeList<
                  ApiProductGraphqlOperationGroupOperationConfigAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'operations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiProductGraphqlOperationGroupOperationConfigOperation>,
            List<Map<String, dynamic>>
          >(
            operations,
            (value) =>
                pulumi.Input.encodeList<
                  ApiProductGraphqlOperationGroupOperationConfigOperation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'quota':
          ?pulumi.Input.mapOptionalInputValue<
            ApiProductGraphqlOperationGroupOperationConfigQuota,
            Map<String, dynamic>
          >(quota, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiSource: pulumi.decodeOptionalInput(
        map['apiSource'],
        pulumi.decodeString,
      ),
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeObjectList(
          value,
          ApiProductGraphqlOperationGroupOperationConfigAttribute.fromMap,
        ),
      ),
      operations: pulumi.decodeOptionalInput(
        map['operations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApiProductGraphqlOperationGroupOperationConfigOperation.fromMap,
        ),
      ),
      quota: pulumi.decodeOptionalObjectInput(
        map['quota'],
        ApiProductGraphqlOperationGroupOperationConfigQuota.fromMap,
      ),
    );
  }
}
