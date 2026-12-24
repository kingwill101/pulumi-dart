// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_grafana_license_association_license_association_args_doc}
/// The set of arguments for LicenseAssociation.
/// {@endtemplate}
/// {@macro pulumi_grafana_license_association_license_association_args_doc}
class const LicenseAssociationArgs({
  /// Token from Grafana Labs that ties your AWS account with a Grafana Labs account.
  final pulumi.Input<String?>? grafanaToken,

  /// Type of license for the workspace license association. Valid values are `ENTERPRISE` and `ENTERPRISE_FREE_TRIAL`.
  required final pulumi.Input<String> licenseType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Workspace ID.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grafanaToken': ?grafanaToken,
      'licenseType': licenseType,
      'region': ?region,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grafanaToken: pulumi.decodeOptionalInput(
        map['grafanaToken'],
        pulumi.decodeString,
      ),
      licenseType: pulumi.decodeInput(map['licenseType'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
