import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_filter_rule_collection.dart';
import 'firewall_policy_nat_rule_collection.dart';

/// {@template pulumi_network_firewall_policy_rule_collection_group_args_doc}
/// The set of arguments for FirewallPolicyRuleCollectionGroup.
/// {@endtemplate}
/// {@macro pulumi_network_firewall_policy_rule_collection_group_args_doc}
class const FirewallPolicyRuleCollectionGroupArgs({
  /// The name of the Firewall Policy.
  required final pulumi.Input<String> firewallPolicyName,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Priority of the Firewall Policy Rule Collection Group resource.
  final pulumi.Input<int?>? priority,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the FirewallPolicyRuleCollectionGroup.
  final pulumi.Input<String?>? ruleCollectionGroupName,

  /// Group of Firewall Policy rule collections.
  final pulumi.Input<List<dynamic>?>? ruleCollections,
}) {
  /// Typed view of [ruleCollections].
  pulumi.Output<
    List<FirewallPolicyRuleCollectionGroupArgsRuleCollectionsUnion>?
  >?
  get ruleCollectionsValue => ruleCollections
      ?.toOutput()
      .apply<List<FirewallPolicyRuleCollectionGroupArgsRuleCollectionsUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              List<FirewallPolicyRuleCollectionGroupArgsRuleCollectionsUnion>
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    FirewallPolicyRuleCollectionGroupArgsRuleCollectionsUnion
                  >(
                    items,
                    FirewallPolicyRuleCollectionGroupArgsRuleCollectionsUnion
                        .fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallPolicyName': firewallPolicyName,
      'id': ?id,
      'name': ?name,
      'priority': ?priority,
      'resourceGroupName': resourceGroupName,
      'ruleCollectionGroupName': ?ruleCollectionGroupName,
      'ruleCollections': ?ruleCollections,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallPolicyName: pulumi.decodeInput(
        map['firewallPolicyName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleCollectionGroupName: pulumi.decodeOptionalInput(
        map['ruleCollectionGroupName'],
        pulumi.decodeString,
      ),
      ruleCollections: pulumi.decodeOptionalInput(
        map['ruleCollections'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}

/// Typed variants selected by the 'ruleCollectionType' wire property.
sealed class FirewallPolicyRuleCollectionGroupArgsRuleCollectionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FirewallPolicyRuleCollectionGroupArgsRuleCollectionsUnion item => item,
    FirewallPolicyFilterRuleCollection item =>
      FirewallPolicyRuleCollectionGroupArgsRuleCollectionsUnionAsFirewallPolicyFilterRuleCollection(
        item,
      ),
    FirewallPolicyNatRuleCollection item =>
      FirewallPolicyRuleCollectionGroupArgsRuleCollectionsUnionAsFirewallPolicyNatRuleCollection(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      FirewallPolicyRuleCollectionGroupArgsRuleCollectionsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid FirewallPolicyRuleCollectionGroupArgsRuleCollectionsUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['ruleCollectionType']) {
    'FirewallPolicyFilterRuleCollection' =>
      FirewallPolicyRuleCollectionGroupArgsRuleCollectionsUnionAsFirewallPolicyFilterRuleCollection(
        FirewallPolicyFilterRuleCollection.fromMap(map),
      ),
    'FirewallPolicyNatRuleCollection' =>
      FirewallPolicyRuleCollectionGroupArgsRuleCollectionsUnionAsFirewallPolicyNatRuleCollection(
        FirewallPolicyNatRuleCollection.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown FirewallPolicyRuleCollectionGroupArgsRuleCollectionsUnion discriminator',
    ),
  };
}

final class const FirewallPolicyRuleCollectionGroupArgsRuleCollectionsUnionAsFirewallPolicyFilterRuleCollection(
  final FirewallPolicyFilterRuleCollection value,
) extends FirewallPolicyRuleCollectionGroupArgsRuleCollectionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleCollectionType': 'FirewallPolicyFilterRuleCollection',
    ...value.toMap(),
  };
}

final class const FirewallPolicyRuleCollectionGroupArgsRuleCollectionsUnionAsFirewallPolicyNatRuleCollection(
  final FirewallPolicyNatRuleCollection value,
) extends FirewallPolicyRuleCollectionGroupArgsRuleCollectionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleCollectionType': 'FirewallPolicyNatRuleCollection',
    ...value.toMap(),
  };
}
