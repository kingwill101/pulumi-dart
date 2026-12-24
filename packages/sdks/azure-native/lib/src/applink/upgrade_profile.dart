// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fully_managed_upgrade_profile.dart';
import 'self_managed_upgrade_profile.dart';

/// AppLinkMember upgrade profile.
class const UpgradeProfile({
  /// Fully managed upgrade profile.
  final pulumi.Input<FullyManagedUpgradeProfile?>? fullyManagedUpgradeProfile,

  /// Upgrade mode.
  required final pulumi.Input<dynamic> mode,

  /// Self managed upgrade profile.
  final pulumi.Input<SelfManagedUpgradeProfile?>? selfManagedUpgradeProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fullyManagedUpgradeProfile':
          ?pulumi.Input.mapOptionalInputValue<
            FullyManagedUpgradeProfile,
            Map<String, dynamic>
          >(fullyManagedUpgradeProfile, (value) => value.toMap()),
      'mode': mode,
      'selfManagedUpgradeProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SelfManagedUpgradeProfile,
            Map<String, dynamic>
          >(selfManagedUpgradeProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fullyManagedUpgradeProfile: pulumi.decodeOptionalObjectInput(
        map['fullyManagedUpgradeProfile'],
        FullyManagedUpgradeProfile.fromMap,
      ),
      mode: pulumi.decodeInput(map['mode'], (value) => value),
      selfManagedUpgradeProfile: pulumi.decodeOptionalObjectInput(
        map['selfManagedUpgradeProfile'],
        SelfManagedUpgradeProfile.fromMap,
      ),
    );
  }
}
