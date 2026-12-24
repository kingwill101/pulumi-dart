// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_group_policy_pack_reference_input.dart';
import 'policy_group_stack_reference.dart';

/// {@template pulumi_index_policy_group_args_doc}
/// The set of arguments for PolicyGroup.
/// {@endtemplate}
/// {@macro pulumi_index_policy_group_args_doc}
class PolicyGroupArgs {
  /// List of accounts that belong to this policy group.
  final pulumi.Input<List<String>?>? accounts;

  /// The entity type for the policy group. Valid values are 'stacks' or 'accounts'. Defaults to 'stacks'.
  final pulumi.Input<String?>? entityType;

  /// The mode for the policy group. Valid values are 'audit' (reports violations) or 'preventative' (blocks operations). Defaults to 'audit'.
  final pulumi.Input<String?>? mode;

  /// The name of the policy group, up to 100 characters. Only letters, digits, hyphens, underscores, spaces and periods are allowed, and the name can't begin or end with a space. If omitted, Pulumi generates a name from the resource's logical name plus a random suffix, or follows the stack's [autonaming configuration](https://www.pulumi.com/docs/iac/concepts/resources/names/#autonaming). Characters that aren't allowed in the logical name are replaced with hyphens.
  final pulumi.Input<String?>? name;

  /// The name of the Pulumi organization the policy group belongs to.
  final pulumi.Input<String> organizationName;

  /// List of policy packs applied to this policy group.
  final pulumi.Input<List<PolicyGroupPolicyPackReferenceInput>?>? policyPacks;

  /// List of stack references that belong to this policy group.
  final pulumi.Input<List<PolicyGroupStackReference>?>? stacks;

  /// Creates a new [PolicyGroupArgs].
  /// [accounts] List of accounts that belong to this policy group.
  /// [entityType] The entity type for the policy group. Valid values are 'stacks' or 'accounts'. Defaults to 'stacks'.
  /// [mode] The mode for the policy group. Valid values are 'audit' (reports violations) or 'preventative' (blocks operations). Defaults to 'audit'.
  /// [name] The name of the policy group, up to 100 characters. Only letters, digits, hyphens, underscores, spaces and periods are allowed, and the name can't begin or end with a space. If omitted, Pulumi generates a name from the resource's logical name plus a random suffix, or follows the stack's [autonaming configuration](https://www.pulumi.com/docs/iac/concepts/resources/names/#autonaming). Characters that aren't allowed in the logical name are replaced with hyphens.
  /// [organizationName] The name of the Pulumi organization the policy group belongs to.
  /// [policyPacks] List of policy packs applied to this policy group.
  /// [stacks] List of stack references that belong to this policy group.
  new({
    this.accounts,
    pulumi.Input<String?>? entityType,
    pulumi.Input<String?>? mode,
    this.name,
    required this.organizationName,
    this.policyPacks,
    this.stacks,
  }) : entityType = entityType ?? pulumi.Input.fromValue('stacks'),
       mode = mode ?? pulumi.Input.fromValue('audit');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accounts': ?accounts,
      'entityType': ?entityType,
      'mode': ?mode,
      'name': ?name,
      'organizationName': organizationName,
      'policyPacks':
          ?pulumi.Input.mapOptionalInputValue<
            List<PolicyGroupPolicyPackReferenceInput>,
            List<Map<String, dynamic>>
          >(
            policyPacks,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyGroupPolicyPackReferenceInput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stacks':
          ?pulumi.Input.mapOptionalInputValue<
            List<PolicyGroupStackReference>,
            List<Map<String, dynamic>>
          >(
            stacks,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyGroupStackReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accounts: pulumi.decodeOptionalInput(
        map['accounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      entityType: pulumi.decodeOptionalInput(
        map['entityType'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      policyPacks: pulumi.decodeOptionalInput(
        map['policyPacks'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyGroupPolicyPackReferenceInput.fromMap,
        ),
      ),
      stacks: pulumi.decodeOptionalInput(
        map['stacks'],
        (value) =>
            pulumi.decodeObjectList(value, PolicyGroupStackReference.fromMap),
      ),
    );
  }
}
