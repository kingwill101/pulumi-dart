// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ResourcePolicy resources.
class const ResourcePolicyState({
  /// Whether to bypass the resource policy lockout safety check. Setting this value to true increases the risk that the policy becomes unmanageable. Do not set this value to true indiscriminately. Use this parameter only when you include a policy in the request and you intend to prevent the principal that is making the request from making a subsequent PutResourcePolicy request. The default value is `false`.
  final pulumi.Input<bool?>? bypassPolicyLockoutCheck,

  /// When the policy was last updated, in Unix time seconds.
  final pulumi.Input<String?>? lastUpdatedTime,

  /// JSON string of the resource policy or resource policy document, which can be up to 5kb in size.
  final pulumi.Input<String?>? policyDocument,

  /// Name of the resource policy. Must be unique within a specific Amazon Web Services account.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? policyName,

  /// Specific policy revision, to ensure an atomic create operation. By default the resource policy is created if it does not exist, or updated with an incremented revision ID. The revision ID is unique to each policy in the account. If the policy revision ID does not match the latest revision ID, the operation will fail with an InvalidPolicyRevisionIdException exception. You can also provide a PolicyRevisionId of 0. In this case, the operation will fail with an InvalidPolicyRevisionIdException exception if a resource policy with the same name already exists.
  final pulumi.Input<String?>? policyRevisionId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bypassPolicyLockoutCheck': ?bypassPolicyLockoutCheck,
      'lastUpdatedTime': ?lastUpdatedTime,
      'policyDocument': ?policyDocument,
      'policyName': ?policyName,
      'policyRevisionId': ?policyRevisionId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bypassPolicyLockoutCheck: pulumi.decodeOptionalInput(
        map['bypassPolicyLockoutCheck'],
        pulumi.decodeBool,
      ),
      lastUpdatedTime: pulumi.decodeOptionalInput(
        map['lastUpdatedTime'],
        pulumi.decodeString,
      ),
      policyDocument: pulumi.decodeOptionalInput(
        map['policyDocument'],
        pulumi.decodeString,
      ),
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
        pulumi.decodeString,
      ),
      policyRevisionId: pulumi.decodeOptionalInput(
        map['policyRevisionId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
