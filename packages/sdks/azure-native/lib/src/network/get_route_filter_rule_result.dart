// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRouteFilterRule.
class const GetRouteFilterRuleResult({
  /// The access type of the rule.
  final String? access,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The collection for bgp community values to filter on. e.g. ['12076:5010','12076:5020'].
  final List<String>? communities,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// Resource location.
  final String? location,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final String? name,

  /// The provisioning state of the route filter rule resource.
  final String? provisioningState,

  /// The rule type of the rule.
  final String? routeFilterRuleType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'access': ?access,
      'azureApiVersion': ?azureApiVersion,
      'communities': ?communities,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'routeFilterRuleType': ?routeFilterRuleType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      access: pulumi.decodeOptional(map['access'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      communities: pulumi.decodeOptional(
        map['communities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      routeFilterRuleType: pulumi.decodeOptional(
        map['routeFilterRuleType'],
        pulumi.decodeString,
      ),
    );
  }
}
