// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// Result data returned by getNetworkSecurityPerimeterAssociation.
class const GetNetworkSecurityPerimeterAssociationResult({
  /// Access mode on the association.
  final String? accessMode,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Specifies if there are provisioning issues
  final String? hasProvisioningIssues,

  /// Resource ID.
  final String? id,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// The PaaS resource to be associated.
  final SubResourceResponse? privateLinkResource,

  /// Profile id to which the PaaS resource is associated.
  final SubResourceResponse? profile,

  /// The provisioning state of the resource  association resource.
  final String? provisioningState,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessMode': ?accessMode,
      'azureApiVersion': ?azureApiVersion,
      'hasProvisioningIssues': ?hasProvisioningIssues,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'privateLinkResource': ?privateLinkResource?.toMap(),
      'profile': ?profile?.toMap(),
      'provisioningState': ?provisioningState,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessMode: pulumi.decodeOptional(map['accessMode'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      hasProvisioningIssues: pulumi.decodeOptional(
        map['hasProvisioningIssues'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateLinkResource: pulumi.decodeNullableObject(
        map['privateLinkResource'],
        SubResourceResponse.fromMap,
      ),
      profile: pulumi.decodeNullableObject(
        map['profile'],
        SubResourceResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
