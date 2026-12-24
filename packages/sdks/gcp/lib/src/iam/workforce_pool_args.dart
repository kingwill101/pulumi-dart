// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workforce_pool_access_restrictions.dart';

/// {@template pulumi_iam_workforce_pool_workforce_pool_args_doc}
/// The set of arguments for WorkforcePool.
/// {@endtemplate}
/// {@macro pulumi_iam_workforce_pool_workforce_pool_args_doc}
class const WorkforcePoolArgs({
  /// Configure access restrictions on the workforce pool users. This is an optional field. If specified web
  /// sign-in can be restricted to given set of services or programmatic sign-in can be disabled for pool users.
  /// Structure is documented below.
  final pulumi.Input<WorkforcePoolAccessRestrictions?>? accessRestrictions,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A user-specified description of the pool. Cannot exceed 256 characters.
  final pulumi.Input<String?>? description,

  /// Whether the pool is disabled. You cannot use a disabled pool to exchange tokens,
  /// or use existing tokens to access resources. If the pool is re-enabled, existing tokens grant access again.
  final pulumi.Input<bool?>? disabled,

  /// A user-specified display name of the pool in Google Cloud Console. Cannot exceed 32 characters.
  final pulumi.Input<String?>? displayName,

  /// The location for the resource.
  required final pulumi.Input<String> location,

  /// Immutable. The resource name of the parent. Format: `organizations/{org-id}`.
  required final pulumi.Input<String> parent,

  /// Duration that the Google Cloud access tokens, console sign-in sessions,
  /// and `gcloud` sign-in sessions from this pool are valid.
  /// Must be greater than 15 minutes (900s) and less than 12 hours (43200s).
  /// If `sessionDuration` is not configured, minted credentials have a default duration of one hour (3600s).
  /// A duration in seconds with up to nine fractional digits, ending with '`s`'. Example: "`3.5s`".
  final pulumi.Input<String?>? sessionDuration,

  /// The name of the pool. The ID must be a globally unique string of 6 to 63 lowercase letters,
  /// digits, or hyphens. It must start with a letter, and cannot have a trailing hyphen.
  /// The prefix `gcp-` is reserved for use by Google, and may not be specified.
  required final pulumi.Input<String> workforcePoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            WorkforcePoolAccessRestrictions,
            Map<String, dynamic>
          >(accessRestrictions, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'disabled': ?disabled,
      'displayName': ?displayName,
      'location': location,
      'parent': parent,
      'sessionDuration': ?sessionDuration,
      'workforcePoolId': workforcePoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessRestrictions: pulumi.decodeOptionalObjectInput(
        map['accessRestrictions'],
        WorkforcePoolAccessRestrictions.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      sessionDuration: pulumi.decodeOptionalInput(
        map['sessionDuration'],
        pulumi.decodeString,
      ),
      workforcePoolId: pulumi.decodeInput(
        map['workforcePoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
