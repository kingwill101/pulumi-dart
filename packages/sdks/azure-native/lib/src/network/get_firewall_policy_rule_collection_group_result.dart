import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_filter_rule_collection_response.dart';
import 'firewall_policy_nat_rule_collection_response.dart';

/// Result data returned by getFirewallPolicyRuleCollectionGroup.
class const GetFirewallPolicyRuleCollectionGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final String? name,

  /// Priority of the Firewall Policy Rule Collection Group resource.
  final int? priority,

  /// The provisioning state of the firewall policy rule collection group resource.
  final String? provisioningState,

  /// Group of Firewall Policy rule collections.
  final List<dynamic>? ruleCollections,

  /// A read-only string that represents the size of the FirewallPolicyRuleCollectionGroupProperties in MB. (ex 1.2MB)
  final String? size,

  /// Rule Group type.
  final String? type,
}) {
  /// Typed view of [ruleCollections].
  List<GetFirewallPolicyRuleCollectionGroupResultRuleCollectionsUnion>?
  get ruleCollectionsValue =>
      pulumi.decodeOptional<
        List<GetFirewallPolicyRuleCollectionGroupResultRuleCollectionsUnion>
      >(
        ruleCollections,
        (items) =>
            pulumi.decodeList<
              GetFirewallPolicyRuleCollectionGroupResultRuleCollectionsUnion
            >(
              items,
              GetFirewallPolicyRuleCollectionGroupResultRuleCollectionsUnion
                  .fromValue,
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'priority': ?priority,
      'provisioningState': ?provisioningState,
      'ruleCollections': ?ruleCollections,
      'size': ?size,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      ruleCollections: pulumi.decodeOptional(
        map['ruleCollections'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'ruleCollectionType' wire property.
sealed class GetFirewallPolicyRuleCollectionGroupResultRuleCollectionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetFirewallPolicyRuleCollectionGroupResultRuleCollectionsUnion item => item,
    FirewallPolicyFilterRuleCollectionResponse item =>
      GetFirewallPolicyRuleCollectionGroupResultRuleCollectionsUnionAsFirewallPolicyFilterRuleCollectionResponse(
        item,
      ),
    FirewallPolicyNatRuleCollectionResponse item =>
      GetFirewallPolicyRuleCollectionGroupResultRuleCollectionsUnionAsFirewallPolicyNatRuleCollectionResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetFirewallPolicyRuleCollectionGroupResultRuleCollectionsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetFirewallPolicyRuleCollectionGroupResultRuleCollectionsUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['ruleCollectionType']) {
    'FirewallPolicyFilterRuleCollection' =>
      GetFirewallPolicyRuleCollectionGroupResultRuleCollectionsUnionAsFirewallPolicyFilterRuleCollectionResponse(
        FirewallPolicyFilterRuleCollectionResponse.fromMap(map),
      ),
    'FirewallPolicyNatRuleCollection' =>
      GetFirewallPolicyRuleCollectionGroupResultRuleCollectionsUnionAsFirewallPolicyNatRuleCollectionResponse(
        FirewallPolicyNatRuleCollectionResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetFirewallPolicyRuleCollectionGroupResultRuleCollectionsUnion discriminator',
    ),
  };
}

final class const GetFirewallPolicyRuleCollectionGroupResultRuleCollectionsUnionAsFirewallPolicyFilterRuleCollectionResponse(
  final FirewallPolicyFilterRuleCollectionResponse value,
) extends GetFirewallPolicyRuleCollectionGroupResultRuleCollectionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleCollectionType': 'FirewallPolicyFilterRuleCollection',
    ...value.toMap(),
  };
}

final class const GetFirewallPolicyRuleCollectionGroupResultRuleCollectionsUnionAsFirewallPolicyNatRuleCollectionResponse(
  final FirewallPolicyNatRuleCollectionResponse value,
) extends GetFirewallPolicyRuleCollectionGroupResultRuleCollectionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleCollectionType': 'FirewallPolicyNatRuleCollection',
    ...value.toMap(),
  };
}
