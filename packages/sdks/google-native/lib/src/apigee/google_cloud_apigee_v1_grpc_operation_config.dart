// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_attribute.dart';
import 'google_cloud_apigee_v1_quota.dart';

/// Binds the resources in a proxy or remote service with the gRPC operation and its associated quota enforcement.
class const GoogleCloudApigeeV1GrpcOperationConfig({
  /// Name of the API proxy with which the gRPC operation and quota are associated.
  required final pulumi.Input<String> apiSource,

  /// Custom attributes associated with the operation.
  final pulumi.Input<List<GoogleCloudApigeeV1Attribute>?>? attributes,

  /// List of unqualified gRPC method names for the proxy to which quota will be applied. If this field is empty, the Quota will apply to all operations on the gRPC service defined on the proxy. Example: Given a proxy that is configured to serve com.petstore.PetService, the methods com.petstore.PetService.ListPets and com.petstore.PetService.GetPet would be specified here as simply ["ListPets", "GetPet"].
  final pulumi.Input<List<String>?>? methods,

  /// Quota parameters to be enforced for the methods and API source combination. If none are specified, quota enforcement will not be done.
  final pulumi.Input<GoogleCloudApigeeV1Quota?>? quota,

  /// gRPC Service name associated to be associated with the API proxy, on which quota rules can be applied upon.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiSource': apiSource,
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudApigeeV1Attribute>,
            List<Map<String, dynamic>>
          >(
            attributes,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudApigeeV1Attribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'methods': ?methods,
      'quota':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudApigeeV1Quota,
            Map<String, dynamic>
          >(quota, (value) => value.toMap()),
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiSource: pulumi.decodeInput(map['apiSource'], pulumi.decodeString),
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1Attribute.fromMap,
        ),
      ),
      methods: pulumi.decodeOptionalInput(
        map['methods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      quota: pulumi.decodeOptionalObjectInput(
        map['quota'],
        GoogleCloudApigeeV1Quota.fromMap,
      ),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
