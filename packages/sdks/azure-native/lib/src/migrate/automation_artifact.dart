// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_file_share_hydration_profile.dart';

/// Class for automation artifact.
class const AutomationArtifact({
  /// Gets or sets the artifacts.
  final pulumi.Input<Map<String, String>?>? artifacts,

  /// Azure file share profile for hydration of application folders not mounted on
  /// the container file system.
  final pulumi.Input<AzureFileShareHydrationProfile?>? azureFileShareProfile,

  /// Gets or sets the status of automation artifacts.
  final pulumi.Input<dynamic>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifacts': ?artifacts,
      'azureFileShareProfile':
          ?pulumi.Input.mapOptionalInputValue<
            AzureFileShareHydrationProfile,
            Map<String, dynamic>
          >(azureFileShareProfile, (value) => value.toMap()),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifacts: pulumi.decodeOptionalInput(
        map['artifacts'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      azureFileShareProfile: pulumi.decodeOptionalObjectInput(
        map['azureFileShareProfile'],
        AzureFileShareHydrationProfile.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
    );
  }
}
