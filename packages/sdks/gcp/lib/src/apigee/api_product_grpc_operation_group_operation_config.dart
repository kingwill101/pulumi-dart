// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_product_grpc_operation_group_operation_config_attribute.dart';
import 'api_product_grpc_operation_group_operation_config_quota.dart';

class const ApiProductGrpcOperationGroupOperationConfig({
  /// Required. Name of the API proxy with which the gRPC operation and quota are associated.
  final pulumi.Input<String?>? apiSource,

  /// Custom attributes associated with the operation.
  /// Structure is documented below.
  final pulumi.Input<
    List<ApiProductGrpcOperationGroupOperationConfigAttribute>?
  >?
  attributes,

  /// List of unqualified gRPC method names for the proxy to which quota will be applied. If this field is empty, the Quota will apply to all operations on the gRPC service defined on the proxy.
  /// Example: Given a proxy that is configured to serve com.petstore.PetService, the methods com.petstore.PetService.ListPets and com.petstore.PetService.GetPet would be specified here as simply ["ListPets", "GetPet"].
  /// Note: Currently, you can specify only a single GraphQLOperation. Specifying more than one will cause the operation to fail.
  final pulumi.Input<List<String>?>? methods,

  /// Quota parameters to be enforced for the resources, methods, and API source combination. If none are specified, quota enforcement will not be done.
  /// Structure is documented below.
  final pulumi.Input<ApiProductGrpcOperationGroupOperationConfigQuota?>? quota,

  /// Required. gRPC Service name associated to be associated with the API proxy, on which quota rules can be applied upon.
  final pulumi.Input<String?>? service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiSource': ?apiSource,
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiProductGrpcOperationGroupOperationConfigAttribute>,
            List<Map<String, dynamic>>
          >(
            attributes,
            (value) =>
                pulumi.Input.encodeList<
                  ApiProductGrpcOperationGroupOperationConfigAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'methods': ?methods,
      'quota':
          ?pulumi.Input.mapOptionalInputValue<
            ApiProductGrpcOperationGroupOperationConfigQuota,
            Map<String, dynamic>
          >(quota, (value) => value.toMap()),
      'service': ?service,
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
          ApiProductGrpcOperationGroupOperationConfigAttribute.fromMap,
        ),
      ),
      methods: pulumi.decodeOptionalInput(
        map['methods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      quota: pulumi.decodeOptionalObjectInput(
        map['quota'],
        ApiProductGrpcOperationGroupOperationConfigQuota.fromMap,
      ),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
    );
  }
}
