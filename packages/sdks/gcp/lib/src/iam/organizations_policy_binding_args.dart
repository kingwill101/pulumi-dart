// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organizations_policy_binding_condition.dart';
import 'organizations_policy_binding_target.dart';

/// {@template pulumi_iam_organizations_policy_binding_organizations_policy_binding_args_doc}
/// The set of arguments for OrganizationsPolicyBinding.
/// {@endtemplate}
/// {@macro pulumi_iam_organizations_policy_binding_organizations_policy_binding_args_doc}
class const OrganizationsPolicyBindingArgs({
  /// Optional. User defined annotations. See https://google.aip.dev/148#annotations for more details such as format and size limitations
  ///
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Represents a textual expression in the Common Expression Language
  /// (CEL) syntax. CEL is a C-like expression language. The syntax and semantics of
  /// CEL are documented at https://github.com/google/cel-spec.
  /// Example (Comparison):
  /// title: \"Summary size limit\"
  /// description: \"Determines if a summary is less than 100 chars\"
  /// expression: \"document.summary.size() &lt; 100\"
  /// Example
  /// (Equality):
  /// title: \"Requestor is owner\"
  /// description: \"Determines if requestor is the document owner\"
  /// expression: \"document.owner == request.auth.claims.email\"  Example
  /// (Logic):
  /// title: \"Public documents\"
  /// description: \"Determine whether the document should be publicly visible\"
  /// expression: \"document.type != 'private' && document.type != 'internal'\"
  /// Example (Data Manipulation):
  /// title: \"Notification string\"
  /// description: \"Create a notification string with a timestamp.\"
  /// expression: \"'New message received at ' + string(document.create_time)\"
  /// The exact variables and functions that may be referenced within an expression are
  /// determined by the service that evaluates it. See the service documentation for
  /// additional information.
  /// Conditions are currently only supported when the bound policy is a principal access boundary policy.
  /// Structure is documented below.
  final pulumi.Input<OrganizationsPolicyBindingCondition?>? condition,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Optional. The description of the policy binding. Must be less than or equal to 63 characters.
  final pulumi.Input<String?>? displayName,

  /// The location of the Policy Binding
  required final pulumi.Input<String> location,

  /// The parent organization of the Policy Binding.
  required final pulumi.Input<String> organization,

  /// Required. Immutable. The resource name of the policy to be bound. The binding parent and policy must belong to the same Organization (or Project).
  required final pulumi.Input<String> policy,

  /// The Policy Binding ID.
  required final pulumi.Input<String> policyBindingId,

  /// Immutable. The kind of the policy to attach in this binding. This
  /// field must be one of the following:  - Left empty (will be automatically set
  /// to the policy kind) - The input policy kind   Possible values:  POLICY_KIND_UNSPECIFIED PRINCIPAL_ACCESS_BOUNDARY ACCESS
  final pulumi.Input<String?>? policyKind,

  /// Target is the full resource name of the resource to which the policy will be bound. Immutable once set.
  /// Exactly one of `principalSet` (for principal access boundary policy bindings) or
  /// `resource` (for access policy bindings) must be set.
  /// Structure is documented below.
  required final pulumi.Input<OrganizationsPolicyBindingTarget> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationsPolicyBindingCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'location': location,
      'organization': organization,
      'policy': policy,
      'policyBindingId': policyBindingId,
      'policyKind': ?policyKind,
      'target':
          pulumi.Input.mapInputValue<
            OrganizationsPolicyBindingTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        OrganizationsPolicyBindingCondition.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeInput(map['policy'], pulumi.decodeString),
      policyBindingId: pulumi.decodeInput(
        map['policyBindingId'],
        pulumi.decodeString,
      ),
      policyKind: pulumi.decodeOptionalInput(
        map['policyKind'],
        pulumi.decodeString,
      ),
      target: pulumi.decodeObjectInput(
        map['target'],
        OrganizationsPolicyBindingTarget.fromMap,
      ),
    );
  }
}
