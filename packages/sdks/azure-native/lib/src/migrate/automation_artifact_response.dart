// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_file_share_hydration_profile_response.dart';

/// Class for automation artifact.
class const AutomationArtifactResponse({
  /// Gets or sets the artifacts.
  final pulumi.Input<Map<String, String>?>? artifacts,

  /// Azure file share profile for hydration of application folders not mounted on
  /// the container file system.
  final pulumi.Input<AzureFileShareHydrationProfileResponse?>?
  azureFileShareProfile,

  /// Gets or sets the status of automation artifacts.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifacts': ?artifacts,
      'azureFileShareProfile':
          ?pulumi.Input.mapOptionalInputValue<
            AzureFileShareHydrationProfileResponse,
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
        AzureFileShareHydrationProfileResponse.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
