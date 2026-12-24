// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'object_reference_definition_response.dart';

/// Properties for HelmRelease objects
class const HelmReleasePropertiesDefinitionResponse({
  /// Total number of times that the HelmRelease failed to install or upgrade
  final pulumi.Input<double?>? failureCount,

  /// The reference to the HelmChart object used as the source to this HelmRelease
  final pulumi.Input<ObjectReferenceDefinitionResponse?>? helmChartRef,

  /// Number of times that the HelmRelease failed to install
  final pulumi.Input<double?>? installFailureCount,

  /// The revision number of the last released object change
  final pulumi.Input<double?>? lastRevisionApplied,

  /// Number of times that the HelmRelease failed to upgrade
  final pulumi.Input<double?>? upgradeFailureCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureCount': ?failureCount,
      'helmChartRef':
          ?pulumi.Input.mapOptionalInputValue<
            ObjectReferenceDefinitionResponse,
            Map<String, dynamic>
          >(helmChartRef, (value) => value.toMap()),
      'installFailureCount': ?installFailureCount,
      'lastRevisionApplied': ?lastRevisionApplied,
      'upgradeFailureCount': ?upgradeFailureCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureCount: pulumi.decodeOptionalInput(
        map['failureCount'],
        pulumi.decodeNumber,
      ),
      helmChartRef: pulumi.decodeOptionalObjectInput(
        map['helmChartRef'],
        ObjectReferenceDefinitionResponse.fromMap,
      ),
      installFailureCount: pulumi.decodeOptionalInput(
        map['installFailureCount'],
        pulumi.decodeNumber,
      ),
      lastRevisionApplied: pulumi.decodeOptionalInput(
        map['lastRevisionApplied'],
        pulumi.decodeNumber,
      ),
      upgradeFailureCount: pulumi.decodeOptionalInput(
        map['upgradeFailureCount'],
        pulumi.decodeNumber,
      ),
    );
  }
}
