// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'upgrade_distribution_containeranalysis_v1alpha1.dart';
import 'version_containeranalysis_v1alpha1.dart';

/// An Upgrade Occurrence represents that a specific resource_url could install a specific upgrade. This presence is supplied via local sources (i.e. it is present in the mirror and the running system has noticed its availability).
class const UpgradeOccurrenceContaineranalysisV1alpha1({
  /// Metadata about the upgrade for available for the specific operating system for the resource_url. This allows efficient filtering, as well as making it easier to use the occurrence.
  final pulumi.Input<UpgradeDistributionContaineranalysisV1alpha1?>?
  distribution,

  /// Required - The package this Upgrade is for.
  final pulumi.Input<String?>? package,

  /// Required - The version of the package in a machine + human readable form.
  final pulumi.Input<VersionContaineranalysisV1alpha1?>? parsedVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'distribution':
          ?pulumi.Input.mapOptionalInputValue<
            UpgradeDistributionContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(distribution, (value) => value.toMap()),
      'package': ?package,
      'parsedVersion':
          ?pulumi.Input.mapOptionalInputValue<
            VersionContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(parsedVersion, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      distribution: pulumi.decodeOptionalObjectInput(
        map['distribution'],
        UpgradeDistributionContaineranalysisV1alpha1.fromMap,
      ),
      package: pulumi.decodeOptionalInput(map['package'], pulumi.decodeString),
      parsedVersion: pulumi.decodeOptionalObjectInput(
        map['parsedVersion'],
        VersionContaineranalysisV1alpha1.fromMap,
      ),
    );
  }
}
