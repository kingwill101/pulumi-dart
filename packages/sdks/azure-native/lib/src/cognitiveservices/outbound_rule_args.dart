// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cognitiveservices_outbound_rule_args_doc}
/// The set of arguments for OutboundRule.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_outbound_rule_args_doc}
class const OutboundRuleArgs({
  /// The name of Cognitive Services account.
  required final pulumi.Input<String> accountName,

  /// Name of the managedNetwork associated with the cognitive services account. Only 'default' is supported.
  required final pulumi.Input<String> managedNetworkName,

  /// Outbound Rule for the managed network of a cognitive services account.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the cognitive services account managed network outbound rule
  final pulumi.Input<String?>? ruleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'managedNetworkName': managedNetworkName,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
      'ruleName': ?ruleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      managedNetworkName: pulumi.decodeInput(
        map['managedNetworkName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
    );
  }
}
