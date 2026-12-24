// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_policy_boolean_policy.dart';
import 'organization_policy_list_policy.dart';
import 'organization_policy_restore_policy.dart';

/// Input properties used for looking up and filtering OrganizationPolicy resources.
class const OrganizationPolicyState({
  /// A boolean policy is a constraint that is either enforced or not. Structure is documented below.
  final pulumi.Input<OrganizationPolicyBooleanPolicy?>? booleanPolicy,

  /// The name of the Constraint the Policy is configuring, for example, `serviceuser.services`. Check out the [complete list of available constraints](https://docs.cloud.google.com/resource-manager/docs/organization-policy/understanding-constraints#available_constraints).
  ///
  /// - - -
  final pulumi.Input<String?>? constraint,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  ///
  /// - - -
  final pulumi.Input<String?>? deletionPolicy,

  /// (Computed) The etag of the organization policy. `etag` is used for optimistic concurrency control as a way to help prevent simultaneous updates of a policy from overwriting each other.
  final pulumi.Input<String?>? etag,

  /// The resource name of the folder to set the policy for. Its format is folders/{folder_id}.
  final pulumi.Input<String?>? folder,

  /// A policy that can define specific values that are allowed or denied for the given constraint. It
  /// can also be used to allow or deny all values. Structure is documented below.
  final pulumi.Input<OrganizationPolicyListPolicy?>? listPolicy,

  /// A restore policy is a constraint to restore the default policy. Structure is documented below.
  ///
  /// &gt; **Note:** If none of [`booleanPolicy`, `listPolicy`, `restorePolicy`] are defined the policy for a given constraint will
  /// effectively be unset. This is represented in the UI as the constraint being 'Inherited'.
  final pulumi.Input<OrganizationPolicyRestorePolicy?>? restorePolicy,

  /// (Computed) The timestamp in RFC3339 UTC "Zulu" format, accurate to nanoseconds, representing when the variable was last updated. Example: "2016-10-09T12:33:37.578138407Z".
  final pulumi.Input<String?>? updateTime,

  /// Version of the Policy. Default version is 0.
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'booleanPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationPolicyBooleanPolicy,
            Map<String, dynamic>
          >(booleanPolicy, (value) => value.toMap()),
      'constraint': ?constraint,
      'deletionPolicy': ?deletionPolicy,
      'etag': ?etag,
      'folder': ?folder,
      'listPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationPolicyListPolicy,
            Map<String, dynamic>
          >(listPolicy, (value) => value.toMap()),
      'restorePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationPolicyRestorePolicy,
            Map<String, dynamic>
          >(restorePolicy, (value) => value.toMap()),
      'updateTime': ?updateTime,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      booleanPolicy: pulumi.decodeOptionalObjectInput(
        map['booleanPolicy'],
        OrganizationPolicyBooleanPolicy.fromMap,
      ),
      constraint: pulumi.decodeOptionalInput(
        map['constraint'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      folder: pulumi.decodeOptionalInput(map['folder'], pulumi.decodeString),
      listPolicy: pulumi.decodeOptionalObjectInput(
        map['listPolicy'],
        OrganizationPolicyListPolicy.fromMap,
      ),
      restorePolicy: pulumi.decodeOptionalObjectInput(
        map['restorePolicy'],
        OrganizationPolicyRestorePolicy.fromMap,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
