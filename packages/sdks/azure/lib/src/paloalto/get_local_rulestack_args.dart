// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_paloalto_get_local_rulestack_get_local_rulestack_args_doc}
/// Arguments for getLocalRulestack.
/// {@endtemplate}
/// {@macro pulumi_paloalto_get_local_rulestack_get_local_rulestack_args_doc}
class const GetLocalRulestackArgs({
  /// The name of this Palo Alto Networks Rulestack.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Palo Alto Networks Rulestack exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
