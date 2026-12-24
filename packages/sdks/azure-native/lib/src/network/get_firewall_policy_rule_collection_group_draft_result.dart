import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_filter_rule_collection_response.dart';
import 'firewall_policy_nat_rule_collection_response.dart';

/// Result data returned by getFirewallPolicyRuleCollectionGroupDraft.
class const GetFirewallPolicyRuleCollectionGroupDraftResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource ID.
  final String? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final String? name,

  /// Priority of the Firewall Policy Rule Collection Group resource.
  final int? priority,

  /// Group of Firewall Policy rule collections.
  final List<dynamic>? ruleCollections,

  /// A read-only string that represents the size of the FirewallPolicyRuleCollectionGroupProperties in MB. (ex 1.2MB)
  final String? size,

  /// Rule Group type.
  final String? type,
}) {
  /// Typed view of [ruleCollections].
  List<GetFirewallPolicyRuleCollectionGroupDraftResultRuleCollectionsUnion>?
  get ruleCollectionsValue =>
      pulumi.decodeOptional<
        List<
          GetFirewallPolicyRuleCollectionGroupDraftResultRuleCollectionsUnion
        >
      >(
        ruleCollections,
        (items) =>
            pulumi.decodeList<
              GetFirewallPolicyRuleCollectionGroupDraftResultRuleCollectionsUnion
            >(
              items,
              GetFirewallPolicyRuleCollectionGroupDraftResultRuleCollectionsUnion
                  .fromValue,
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'priority': ?priority,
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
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
sealed class GetFirewallPolicyRuleCollectionGroupDraftResultRuleCollectionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetFirewallPolicyRuleCollectionGroupDraftResultRuleCollectionsUnion item =>
      item,
    FirewallPolicyFilterRuleCollectionResponse item =>
      GetFirewallPolicyRuleCollectionGroupDraftResultRuleCollectionsUnionAsFirewallPolicyFilterRuleCollectionResponse(
        item,
      ),
    FirewallPolicyNatRuleCollectionResponse item =>
      GetFirewallPolicyRuleCollectionGroupDraftResultRuleCollectionsUnionAsFirewallPolicyNatRuleCollectionResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetFirewallPolicyRuleCollectionGroupDraftResultRuleCollectionsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetFirewallPolicyRuleCollectionGroupDraftResultRuleCollectionsUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['ruleCollectionType']) {
    'FirewallPolicyFilterRuleCollection' =>
      GetFirewallPolicyRuleCollectionGroupDraftResultRuleCollectionsUnionAsFirewallPolicyFilterRuleCollectionResponse(
        FirewallPolicyFilterRuleCollectionResponse.fromMap(map),
      ),
    'FirewallPolicyNatRuleCollection' =>
      GetFirewallPolicyRuleCollectionGroupDraftResultRuleCollectionsUnionAsFirewallPolicyNatRuleCollectionResponse(
        FirewallPolicyNatRuleCollectionResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetFirewallPolicyRuleCollectionGroupDraftResultRuleCollectionsUnion discriminator',
    ),
  };
}

final class const GetFirewallPolicyRuleCollectionGroupDraftResultRuleCollectionsUnionAsFirewallPolicyFilterRuleCollectionResponse(
  final FirewallPolicyFilterRuleCollectionResponse value,
) extends GetFirewallPolicyRuleCollectionGroupDraftResultRuleCollectionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleCollectionType': 'FirewallPolicyFilterRuleCollection',
    ...value.toMap(),
  };
}

final class const GetFirewallPolicyRuleCollectionGroupDraftResultRuleCollectionsUnionAsFirewallPolicyNatRuleCollectionResponse(
  final FirewallPolicyNatRuleCollectionResponse value,
) extends GetFirewallPolicyRuleCollectionGroupDraftResultRuleCollectionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleCollectionType': 'FirewallPolicyNatRuleCollection',
    ...value.toMap(),
  };
}
