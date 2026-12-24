// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_address_group_type_networksecurity_v1beta1.dart';

/// {@template pulumi_networksecurity_v1beta1_organization_address_group_networksecurity_v1beta1_args_doc}
/// The set of arguments for OrganizationAddressGroup.
/// {@endtemplate}
/// {@macro pulumi_networksecurity_v1beta1_organization_address_group_networksecurity_v1beta1_args_doc}
class const OrganizationAddressGroupNetworksecurityV1beta1Args({
  /// Required. Short name of the AddressGroup resource to be created. This value should be 1-63 characters long, containing only letters, numbers, hyphens, and underscores, and should not start with a number. E.g. "authz_policy".
  required final pulumi.Input<String> addressGroupId,

  /// Capacity of the Address Group
  required final pulumi.Input<int> capacity,

  /// Optional. Free-text description of the resource.
  final pulumi.Input<String?>? description,

  /// Optional. List of items.
  final pulumi.Input<List<String>?>? items,

  /// Optional. Set of label tags associated with the AddressGroup resource.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Name of the AddressGroup resource. It matches pattern `projects/*/locations/{location}/addressGroups/`.
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> organizationId,

  /// Optional. An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// The type of the Address Group. Possible values are "IPv4" or "IPV6".
  required final pulumi.Input<
    OrganizationAddressGroupTypeNetworksecurityV1beta1
  >
  type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressGroupId': addressGroupId,
      'capacity': capacity,
      'description': ?description,
      'items': ?items,
      'labels': ?labels,
      'location': ?location,
      'name': name,
      'organizationId': organizationId,
      'requestId': ?requestId,
      'type':
          pulumi.Input.mapInputValue<
            OrganizationAddressGroupTypeNetworksecurityV1beta1,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressGroupId: pulumi.decodeInput(
        map['addressGroupId'],
        pulumi.decodeString,
      ),
      capacity: pulumi.decodeInput(map['capacity'], pulumi.decodeInt),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      items: pulumi.decodeOptionalInput(
        map['items'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeEnumInput(
        map['type'],
        OrganizationAddressGroupTypeNetworksecurityV1beta1.fromValue,
      ),
    );
  }
}
