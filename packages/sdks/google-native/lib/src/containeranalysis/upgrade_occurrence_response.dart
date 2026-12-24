// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'upgrade_distribution_response.dart';
import 'version_response.dart';
import 'windows_update_response.dart';

/// An Upgrade Occurrence represents that a specific resource_url could install a specific upgrade. This presence is supplied via local sources (i.e. it is present in the mirror and the running system has noticed its availability). For Windows, both distribution and windows_update contain information for the Windows update.
class const UpgradeOccurrenceResponse({
  /// Metadata about the upgrade for available for the specific operating system for the resource_url. This allows efficient filtering, as well as making it easier to use the occurrence.
  required final pulumi.Input<UpgradeDistributionResponse> distribution,

  /// Required for non-Windows OS. The package this Upgrade is for.
  required final pulumi.Input<String> package,

  /// Required for non-Windows OS. The version of the package in a machine + human readable form.
  required final pulumi.Input<VersionResponse> parsedVersion,

  /// Required for Windows OS. Represents the metadata about the Windows update.
  required final pulumi.Input<WindowsUpdateResponse> windowsUpdate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'distribution':
          pulumi.Input.mapInputValue<
            UpgradeDistributionResponse,
            Map<String, dynamic>
          >(distribution, (value) => value.toMap()),
      'package': package,
      'parsedVersion':
          pulumi.Input.mapInputValue<VersionResponse, Map<String, dynamic>>(
            parsedVersion,
            (value) => value.toMap(),
          ),
      'windowsUpdate':
          pulumi.Input.mapInputValue<
            WindowsUpdateResponse,
            Map<String, dynamic>
          >(windowsUpdate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      distribution: pulumi.decodeObjectInput(
        map['distribution'],
        UpgradeDistributionResponse.fromMap,
      ),
      package: pulumi.decodeInput(map['package'], pulumi.decodeString),
      parsedVersion: pulumi.decodeObjectInput(
        map['parsedVersion'],
        VersionResponse.fromMap,
      ),
      windowsUpdate: pulumi.decodeObjectInput(
        map['windowsUpdate'],
        WindowsUpdateResponse.fromMap,
      ),
    );
  }
}
