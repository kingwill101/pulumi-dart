// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connectivity_profile.dart';
import 'metadata.dart';
import 'upgrade_profile.dart';

/// AppLink Member properties
class const AppLinkMemberProperties({
  /// Cluster type
  final pulumi.Input<dynamic>? clusterType,

  /// Connectivity profile.
  final pulumi.Input<ConnectivityProfile?>? connectivityProfile,

  /// AppLink Member Metadata
  required final pulumi.Input<Metadata> metadata,

  /// Upgrade profile.
  final pulumi.Input<UpgradeProfile?>? upgradeProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterType': ?clusterType,
      'connectivityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectivityProfile,
            Map<String, dynamic>
          >(connectivityProfile, (value) => value.toMap()),
      'metadata': pulumi.Input.mapInputValue<Metadata, Map<String, dynamic>>(
        metadata,
        (value) => value.toMap(),
      ),
      'upgradeProfile':
          ?pulumi.Input.mapOptionalInputValue<
            UpgradeProfile,
            Map<String, dynamic>
          >(upgradeProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterType: pulumi.decodeOptionalInput(
        map['clusterType'],
        (value) => value,
      ),
      connectivityProfile: pulumi.decodeOptionalObjectInput(
        map['connectivityProfile'],
        ConnectivityProfile.fromMap,
      ),
      metadata: pulumi.decodeObjectInput(map['metadata'], Metadata.fromMap),
      upgradeProfile: pulumi.decodeOptionalObjectInput(
        map['upgradeProfile'],
        UpgradeProfile.fromMap,
      ),
    );
  }
}
