// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connectivity_profile_response.dart';
import 'metadata_response.dart';
import 'observability_profile_response.dart';
import 'upgrade_profile_response.dart';

/// AppLink Member properties
class const AppLinkMemberPropertiesResponse({
  /// Cluster type
  final pulumi.Input<String?>? clusterType,

  /// Connectivity profile.
  final pulumi.Input<ConnectivityProfileResponse?>? connectivityProfile,

  /// AppLink Member Metadata
  required final pulumi.Input<MetadataResponse> metadata,

  /// Observability profile
  final pulumi.Input<ObservabilityProfileResponse?>? observabilityProfile,

  /// Provisioning state
  required final pulumi.Input<String> provisioningState,

  /// Upgrade profile.
  final pulumi.Input<UpgradeProfileResponse?>? upgradeProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterType': ?clusterType,
      'connectivityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectivityProfileResponse,
            Map<String, dynamic>
          >(connectivityProfile, (value) => value.toMap()),
      'metadata':
          pulumi.Input.mapInputValue<MetadataResponse, Map<String, dynamic>>(
            metadata,
            (value) => value.toMap(),
          ),
      'observabilityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ObservabilityProfileResponse,
            Map<String, dynamic>
          >(observabilityProfile, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'upgradeProfile':
          ?pulumi.Input.mapOptionalInputValue<
            UpgradeProfileResponse,
            Map<String, dynamic>
          >(upgradeProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterType: pulumi.decodeOptionalInput(
        map['clusterType'],
        pulumi.decodeString,
      ),
      connectivityProfile: pulumi.decodeOptionalObjectInput(
        map['connectivityProfile'],
        ConnectivityProfileResponse.fromMap,
      ),
      metadata: pulumi.decodeObjectInput(
        map['metadata'],
        MetadataResponse.fromMap,
      ),
      observabilityProfile: pulumi.decodeOptionalObjectInput(
        map['observabilityProfile'],
        ObservabilityProfileResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      upgradeProfile: pulumi.decodeOptionalObjectInput(
        map['upgradeProfile'],
        UpgradeProfileResponse.fromMap,
      ),
    );
  }
}
