// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fully_managed_upgrade_profile_response.dart';
import 'self_managed_upgrade_profile_response.dart';

/// AppLinkMember upgrade profile.
class const UpgradeProfileResponse({
  /// Fully managed upgrade profile.
  final pulumi.Input<FullyManagedUpgradeProfileResponse?>?
  fullyManagedUpgradeProfile,

  /// Upgrade mode.
  required final pulumi.Input<String> mode,

  /// Self managed upgrade profile.
  final pulumi.Input<SelfManagedUpgradeProfileResponse?>?
  selfManagedUpgradeProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fullyManagedUpgradeProfile':
          ?pulumi.Input.mapOptionalInputValue<
            FullyManagedUpgradeProfileResponse,
            Map<String, dynamic>
          >(fullyManagedUpgradeProfile, (value) => value.toMap()),
      'mode': mode,
      'selfManagedUpgradeProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SelfManagedUpgradeProfileResponse,
            Map<String, dynamic>
          >(selfManagedUpgradeProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fullyManagedUpgradeProfile: pulumi.decodeOptionalObjectInput(
        map['fullyManagedUpgradeProfile'],
        FullyManagedUpgradeProfileResponse.fromMap,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      selfManagedUpgradeProfile: pulumi.decodeOptionalObjectInput(
        map['selfManagedUpgradeProfile'],
        SelfManagedUpgradeProfileResponse.fromMap,
      ),
    );
  }
}
