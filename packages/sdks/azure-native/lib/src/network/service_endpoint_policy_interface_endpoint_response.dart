// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_endpoint_policy_definition_interface_endpoint_response.dart';
import 'subnet_response.dart';

/// Service End point policy resource.
class const ServiceEndpointPolicyInterfaceEndpointResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  final pulumi.Input<String?>? etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// The provisioning state of the service endpoint policy. Possible values are: 'Updating', 'Deleting', and 'Failed'.
  required final pulumi.Input<String> provisioningState,

  /// The resource GUID property of the service endpoint policy resource.
  required final pulumi.Input<String> resourceGuid,

  /// A collection of service endpoint policy definitions of the service endpoint policy.
  final pulumi.Input<
    List<ServiceEndpointPolicyDefinitionInterfaceEndpointResponse>?
  >?
  serviceEndpointPolicyDefinitions,

  /// A collection of references to subnets.
  required final pulumi.Input<List<SubnetResponse>> subnets,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': name,
      'provisioningState': provisioningState,
      'resourceGuid': resourceGuid,
      'serviceEndpointPolicyDefinitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceEndpointPolicyDefinitionInterfaceEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            serviceEndpointPolicyDefinitions,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceEndpointPolicyDefinitionInterfaceEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnets':
          pulumi.Input.mapInputValue<
            List<SubnetResponse>,
            List<Map<String, dynamic>>
          >(
            subnets,
            (value) =>
                pulumi.Input.encodeList<SubnetResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeInput(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      serviceEndpointPolicyDefinitions: pulumi.decodeOptionalInput(
        map['serviceEndpointPolicyDefinitions'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceEndpointPolicyDefinitionInterfaceEndpointResponse.fromMap,
        ),
      ),
      subnets: pulumi.decodeInput(
        map['subnets'],
        (value) => pulumi.decodeObjectList(value, SubnetResponse.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
