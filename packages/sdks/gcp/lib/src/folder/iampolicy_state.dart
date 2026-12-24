// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering IAMPolicy resources.
class const IAMPolicyState({
  /// (Computed) The etag of the folder's IAM policy.
  final pulumi.Input<String?>? etag,

  /// The resource name of the folder the policy is attached to. Its format is folders/{folder_id}.
  final pulumi.Input<String?>? folder,

  /// The `gcp.organizations.getIAMPolicy` data source that represents
  /// the IAM policy that will be applied to the folder. The policy will be
  /// merged with any existing policy applied to the folder.
  ///
  /// Changing this updates the policy.
  ///
  /// Deleting this removes all policies from the folder, locking out users without
  /// folder-level access.
  final pulumi.Input<String?>? policyData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': ?etag,
      'folder': ?folder,
      'policyData': ?policyData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      folder: pulumi.decodeOptionalInput(map['folder'], pulumi.decodeString),
      policyData: pulumi.decodeOptionalInput(
        map['policyData'],
        pulumi.decodeString,
      ),
    );
  }
}
