// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_default_admin_rule_args_doc}
/// The set of arguments for DefaultAdminRule.
/// {@endtemplate}
/// {@macro pulumi_network_default_admin_rule_args_doc}
class const DefaultAdminRuleArgs({
  /// The name of the network manager Security Configuration.
  required final pulumi.Input<String> configurationName,

  /// Default rule flag.
  final pulumi.Input<String?>? flag,

  /// Whether the rule is custom or default.
  /// Expected value is 'Default'.
  required final pulumi.Input<String> kind,

  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the network manager security Configuration rule collection.
  required final pulumi.Input<String> ruleCollectionName,

  /// The name of the rule.
  final pulumi.Input<String?>? ruleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationName': configurationName,
      'flag': ?flag,
      'kind': kind,
      'networkManagerName': networkManagerName,
      'resourceGroupName': resourceGroupName,
      'ruleCollectionName': ruleCollectionName,
      'ruleName': ?ruleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationName: pulumi.decodeInput(
        map['configurationName'],
        pulumi.decodeString,
      ),
      flag: pulumi.decodeOptionalInput(map['flag'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      networkManagerName: pulumi.decodeInput(
        map['networkManagerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleCollectionName: pulumi.decodeInput(
        map['ruleCollectionName'],
        pulumi.decodeString,
      ),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
    );
  }
}
