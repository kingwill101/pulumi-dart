// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering LicenseAssociation resources.
class const LicenseAssociationState({
  /// If `licenseType` is set to `ENTERPRISE_FREE_TRIAL`, this is the expiration date of the free trial.
  final pulumi.Input<String?>? freeTrialExpiration,

  /// Token from Grafana Labs that ties your AWS account with a Grafana Labs account.
  final pulumi.Input<String?>? grafanaToken,

  /// If `licenseType` is set to `ENTERPRISE`, this is the expiration date of the enterprise license.
  final pulumi.Input<String?>? licenseExpiration,

  /// Type of license for the workspace license association. Valid values are `ENTERPRISE` and `ENTERPRISE_FREE_TRIAL`.
  final pulumi.Input<String?>? licenseType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Workspace ID.
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'freeTrialExpiration': ?freeTrialExpiration,
      'grafanaToken': ?grafanaToken,
      'licenseExpiration': ?licenseExpiration,
      'licenseType': ?licenseType,
      'region': ?region,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      freeTrialExpiration: pulumi.decodeOptionalInput(
        map['freeTrialExpiration'],
        pulumi.decodeString,
      ),
      grafanaToken: pulumi.decodeOptionalInput(
        map['grafanaToken'],
        pulumi.decodeString,
      ),
      licenseExpiration: pulumi.decodeOptionalInput(
        map['licenseExpiration'],
        pulumi.decodeString,
      ),
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
