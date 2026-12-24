// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateDeploymentPropertiesMaintenanceConfig({
  /// Defines auto upgrade period for bundle releases. Manually configured period
  /// cannot be longer than service defined period for bundle releases. This
  /// period must be shorter or equal to major release upgrade period. Not
  /// passing this field during create will equate to using the service default.
  final pulumi.Input<int?>? bundleReleaseUpgradePeriodDays,

  /// Defines auto upgrade period for interim releases. This period must be
  /// shorter or equal to bundle release upgrade period.
  final pulumi.Input<int?>? interimReleaseUpgradePeriodDays,

  /// By default auto upgrade for interim releases are not enabled. If
  /// auto-upgrade is enabled for interim release,  you have to specify
  /// interimReleaseUpgradePeriodDays too.
  final pulumi.Input<bool?>? isInterimReleaseAutoUpgradeEnabled,

  /// Defines auto upgrade period for major releases. Manually configured period
  /// cannot be longer than service defined period for major releases. Not
  /// passing this field during create will equate to using the service default.
  final pulumi.Input<int?>? majorReleaseUpgradePeriodDays,

  /// Defines auto upgrade period for releases with security fix. Manually
  /// configured period cannot be longer than service defined period for security
  /// releases. Not passing this field during create will equate to using the
  /// service default.
  final pulumi.Input<int?>? securityPatchUpgradePeriodDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleReleaseUpgradePeriodDays': ?bundleReleaseUpgradePeriodDays,
      'interimReleaseUpgradePeriodDays': ?interimReleaseUpgradePeriodDays,
      'isInterimReleaseAutoUpgradeEnabled': ?isInterimReleaseAutoUpgradeEnabled,
      'majorReleaseUpgradePeriodDays': ?majorReleaseUpgradePeriodDays,
      'securityPatchUpgradePeriodDays': ?securityPatchUpgradePeriodDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundleReleaseUpgradePeriodDays: pulumi.decodeOptionalInput(
        map['bundleReleaseUpgradePeriodDays'],
        pulumi.decodeInt,
      ),
      interimReleaseUpgradePeriodDays: pulumi.decodeOptionalInput(
        map['interimReleaseUpgradePeriodDays'],
        pulumi.decodeInt,
      ),
      isInterimReleaseAutoUpgradeEnabled: pulumi.decodeOptionalInput(
        map['isInterimReleaseAutoUpgradeEnabled'],
        pulumi.decodeBool,
      ),
      majorReleaseUpgradePeriodDays: pulumi.decodeOptionalInput(
        map['majorReleaseUpgradePeriodDays'],
        pulumi.decodeInt,
      ),
      securityPatchUpgradePeriodDays: pulumi.decodeOptionalInput(
        map['securityPatchUpgradePeriodDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
