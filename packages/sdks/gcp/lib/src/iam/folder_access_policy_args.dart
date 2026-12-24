// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'folder_access_policy_details.dart';

/// {@template pulumi_iam_folder_access_policy_folder_access_policy_args_doc}
/// The set of arguments for FolderAccessPolicy.
/// {@endtemplate}
/// {@macro pulumi_iam_folder_access_policy_folder_access_policy_args_doc}
class const FolderAccessPolicyArgs({
  /// The ID to use for the access policy, which
  /// will become the final component of the access policy's
  /// resource name.
  /// This value must start with a lowercase letter followed by up to 62
  /// lowercase letters, numbers, hyphens, or dots. Pattern,
  /// /a-z{2,62}/.
  /// This value must be unique among all access policies with the same parent.
  required final pulumi.Input<String> accessPolicyId,

  /// User defined annotations. See https://google.aip.dev/148#annotations for
  /// more details such as format and size limitations
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Access policy details.
  /// Structure is documented below.
  final pulumi.Input<FolderAccessPolicyDetails?>? details,

  /// The description of the access policy. Must be less than
  /// or equal to 63 characters.
  final pulumi.Input<String?>? displayName,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> folder,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicyId': accessPolicyId,
      'annotations': ?annotations,
      'deletionPolicy': ?deletionPolicy,
      'details':
          ?pulumi.Input.mapOptionalInputValue<
            FolderAccessPolicyDetails,
            Map<String, dynamic>
          >(details, (value) => value.toMap()),
      'displayName': ?displayName,
      'folder': folder,
      'location': location,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicyId: pulumi.decodeInput(
        map['accessPolicyId'],
        pulumi.decodeString,
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      details: pulumi.decodeOptionalObjectInput(
        map['details'],
        FolderAccessPolicyDetails.fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      folder: pulumi.decodeInput(map['folder'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
    );
  }
}
