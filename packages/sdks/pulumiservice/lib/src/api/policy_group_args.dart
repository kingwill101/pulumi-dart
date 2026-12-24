// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_policy_group_args_doc}
/// The set of arguments for PolicyGroup.
/// {@endtemplate}
/// {@macro pulumi_api_policy_group_args_doc}
class const PolicyGroupArgs({
  /// Preview: an account match rule to create the group with, a boolean expression over Insights account tags. Requires the tag-based policy groups feature; not allowed on preventative groups.
  final pulumi.Input<dynamic>? accountMatchRule,

  /// Agent pool ID for policy evaluation. Defaults to Pulumi hosted pool if not specified.
  final pulumi.Input<String?>? agentPoolId,

  /// Deprecated: a legacy label, `stacks` or `accounts`. When `mode` is omitted it picks the mode (`accounts` → audit, `stacks` → preventative). When this is omitted, it is derived from `mode`. It does not restrict which entities the group can hold.
  final pulumi.Input<String?>? entityType,

  /// The enforcement mode for the policy group (audit or preventative). The mode decides what the group can hold: an audit group holds stacks and Insights accounts, a preventative group holds stacks only. Required unless the deprecated `entityType` is sent. Fixed at creation; it cannot be changed later.
  final pulumi.Input<String?>? mode,

  /// The name of the new policy group. Up to 100 characters, made up of letters, numbers, hyphens, underscores, periods, or spaces, and may not begin or end with a space.
  required final pulumi.Input<String> name,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// Preview: a stack match rule to create the group with, a boolean expression over stack tags. Requires the tag-based policy groups feature.
  final pulumi.Input<dynamic>? stackMatchRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountMatchRule': ?accountMatchRule,
      'agentPoolId': ?agentPoolId,
      'entityType': ?entityType,
      'mode': ?mode,
      'name': name,
      'orgName': orgName,
      'stackMatchRule': ?stackMatchRule,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountMatchRule: pulumi.decodeOptionalInput(
        map['accountMatchRule'],
        (value) => value,
      ),
      agentPoolId: pulumi.decodeOptionalInput(
        map['agentPoolId'],
        pulumi.decodeString,
      ),
      entityType: pulumi.decodeOptionalInput(
        map['entityType'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      stackMatchRule: pulumi.decodeOptionalInput(
        map['stackMatchRule'],
        (value) => value,
      ),
    );
  }
}
