// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'principal_access_boundary_policy_details.dart';

/// {@template pulumi_iam_principal_access_boundary_policy_principal_access_boundary_policy_args_doc}
/// The set of arguments for PrincipalAccessBoundaryPolicy.
/// {@endtemplate}
/// {@macro pulumi_iam_principal_access_boundary_policy_principal_access_boundary_policy_args_doc}
class const PrincipalAccessBoundaryPolicyArgs({
  /// User defined annotations. See https://google.aip.dev/148#annotations
  /// for more details such as format and size limitations
  ///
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

  /// Principal access boundary policy details
  /// Structure is documented below.
  final pulumi.Input<PrincipalAccessBoundaryPolicyDetails?>? details,

  /// The description of the principal access boundary policy. Must be less than or equal to 63 characters.
  final pulumi.Input<String?>? displayName,

  /// The location the principal access boundary policy is in.
  required final pulumi.Input<String> location,

  /// The parent organization of the principal access boundary policy.
  required final pulumi.Input<String> organization,

  /// The ID to use to create the principal access boundary policy.
  /// This value must start with a lowercase letter followed by up to 62 lowercase letters, numbers, hyphens, or dots. Pattern, /a-z{2,62}/.
  required final pulumi.Input<String> principalAccessBoundaryPolicyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'deletionPolicy': ?deletionPolicy,
      'details':
          ?pulumi.Input.mapOptionalInputValue<
            PrincipalAccessBoundaryPolicyDetails,
            Map<String, dynamic>
          >(details, (value) => value.toMap()),
      'displayName': ?displayName,
      'location': location,
      'organization': organization,
      'principalAccessBoundaryPolicyId': principalAccessBoundaryPolicyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
        PrincipalAccessBoundaryPolicyDetails.fromMap,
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
      principalAccessBoundaryPolicyId: pulumi.decodeInput(
        map['principalAccessBoundaryPolicyId'],
        pulumi.decodeString,
      ),
    );
  }
}
