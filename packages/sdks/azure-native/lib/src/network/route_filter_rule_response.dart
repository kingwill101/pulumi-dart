// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Route Filter Rule Resource.
class const RouteFilterRuleResponse({
  /// The access type of the rule.
  required final pulumi.Input<String> access,

  /// The collection for bgp community values to filter on. e.g. ['12076:5010','12076:5020'].
  required final pulumi.Input<List<String>> communities,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The provisioning state of the route filter rule resource.
  required final pulumi.Input<String> provisioningState,

  /// The rule type of the rule.
  required final pulumi.Input<String> routeFilterRuleType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'access': access,
      'communities': communities,
      'etag': etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': provisioningState,
      'routeFilterRuleType': routeFilterRuleType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      access: pulumi.decodeInput(map['access'], pulumi.decodeString),
      communities: pulumi.decodeInput(
        map['communities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      routeFilterRuleType: pulumi.decodeInput(
        map['routeFilterRuleType'],
        pulumi.decodeString,
      ),
    );
  }
}
