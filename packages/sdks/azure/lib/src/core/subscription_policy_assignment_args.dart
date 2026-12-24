// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscription_policy_assignment_identity.dart';
import 'subscription_policy_assignment_non_compliance_message.dart';
import 'subscription_policy_assignment_override.dart';
import 'subscription_policy_assignment_resource_selector.dart';

/// {@template pulumi_core_subscription_policy_assignment_subscription_policy_assignment_args_doc}
/// The set of arguments for SubscriptionPolicyAssignment.
/// {@endtemplate}
/// {@macro pulumi_core_subscription_policy_assignment_subscription_policy_assignment_args_doc}
class const SubscriptionPolicyAssignmentArgs({
  /// A description which should be used for this Policy Assignment.
  final pulumi.Input<String?>? description,

  /// The Display Name for this Policy Assignment.
  final pulumi.Input<String?>? displayName,

  /// Specifies if this Policy should be enforced or not? Defaults to `true`.
  final pulumi.Input<bool?>? enforce,

  /// An `identity` block as defined below.
  ///
  /// &gt; **Note:** The `location` field must also be specified when `identity` is specified.
  final pulumi.Input<SubscriptionPolicyAssignmentIdentity?>? identity,

  /// The Azure Region where the Policy Assignment should exist. Changing this forces a new Policy Assignment to be created.
  final pulumi.Input<String?>? location,

  /// A JSON mapping of any Metadata for this Policy.
  final pulumi.Input<String?>? metadata,

  /// The name which should be used for this Policy Assignment. Changing this forces a new Policy Assignment to be created. Cannot exceed 64 characters in length.
  final pulumi.Input<String?>? name,

  /// One or more `nonComplianceMessage` blocks as defined below.
  final pulumi.Input<List<SubscriptionPolicyAssignmentNonComplianceMessage>?>?
  nonComplianceMessages,

  /// Specifies a list of Resource Scopes (for example a Subscription, or a Resource Group) within this Management Group which are excluded from this Policy.
  final pulumi.Input<List<String>?>? notScopes,

  /// One or more `overrides` blocks as defined below. More detail about `overrides` and `resourceSelectors` see [policy assignment structure](https://learn.microsoft.com/en-us/azure/governance/policy/concepts/assignment-structure)
  final pulumi.Input<List<SubscriptionPolicyAssignmentOverride>?>? overrides,

  /// A JSON mapping of any Parameters for this Policy.
  final pulumi.Input<String?>? parameters,

  /// The ID of the Policy Definition or Policy Definition Set. Changing this forces a new Policy Assignment to be created.
  required final pulumi.Input<String> policyDefinitionId,

  /// One or more `resourceSelectors` blocks as defined below to filter polices by resource properties.
  final pulumi.Input<List<SubscriptionPolicyAssignmentResourceSelector>?>?
  resourceSelectors,

  /// The ID of the Subscription where this Policy Assignment should be created. Changing this forces a new Policy Assignment to be created.
  required final pulumi.Input<String> subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'enforce': ?enforce,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriptionPolicyAssignmentIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'metadata': ?metadata,
      'name': ?name,
      'nonComplianceMessages':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubscriptionPolicyAssignmentNonComplianceMessage>,
            List<Map<String, dynamic>>
          >(
            nonComplianceMessages,
            (value) =>
                pulumi.Input.encodeList<
                  SubscriptionPolicyAssignmentNonComplianceMessage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'notScopes': ?notScopes,
      'overrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubscriptionPolicyAssignmentOverride>,
            List<Map<String, dynamic>>
          >(
            overrides,
            (value) =>
                pulumi.Input.encodeList<
                  SubscriptionPolicyAssignmentOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parameters': ?parameters,
      'policyDefinitionId': policyDefinitionId,
      'resourceSelectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubscriptionPolicyAssignmentResourceSelector>,
            List<Map<String, dynamic>>
          >(
            resourceSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  SubscriptionPolicyAssignmentResourceSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subscriptionId': subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enforce: pulumi.decodeOptionalInput(map['enforce'], pulumi.decodeBool),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        SubscriptionPolicyAssignmentIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nonComplianceMessages: pulumi.decodeOptionalInput(
        map['nonComplianceMessages'],
        (value) => pulumi.decodeObjectList(
          value,
          SubscriptionPolicyAssignmentNonComplianceMessage.fromMap,
        ),
      ),
      notScopes: pulumi.decodeOptionalInput(
        map['notScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      overrides: pulumi.decodeOptionalInput(
        map['overrides'],
        (value) => pulumi.decodeObjectList(
          value,
          SubscriptionPolicyAssignmentOverride.fromMap,
        ),
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        pulumi.decodeString,
      ),
      policyDefinitionId: pulumi.decodeInput(
        map['policyDefinitionId'],
        pulumi.decodeString,
      ),
      resourceSelectors: pulumi.decodeOptionalInput(
        map['resourceSelectors'],
        (value) => pulumi.decodeObjectList(
          value,
          SubscriptionPolicyAssignmentResourceSelector.fromMap,
        ),
      ),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
