// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource representing the Android specific attributes of a Device.
class const GoogleAppsCloudidentityDevicesV1AndroidAttributesResponse({
  /// Whether the device passes Android CTS compliance.
  required final pulumi.Input<bool> ctsProfileMatch,

  /// Whether applications from unknown sources can be installed on device.
  required final pulumi.Input<bool> enabledUnknownSources,

  /// Whether any potentially harmful apps were detected on the device.
  required final pulumi.Input<bool> hasPotentiallyHarmfulApps,

  /// Whether this account is on an owner/primary profile. For phones, only true for owner profiles. Android 4+ devices can have secondary or restricted user profiles.
  required final pulumi.Input<bool> ownerProfileAccount,

  /// Ownership privileges on device.
  required final pulumi.Input<String> ownershipPrivilege,

  /// Whether device supports Android work profiles. If false, this service will not block access to corp data even if an administrator turns on the "Enforce Work Profile" policy.
  required final pulumi.Input<bool> supportsWorkProfile,

  /// Whether Android verified boot status is GREEN.
  required final pulumi.Input<bool> verifiedBoot,

  /// Whether Google Play Protect Verify Apps is enabled.
  required final pulumi.Input<bool> verifyAppsEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ctsProfileMatch': ctsProfileMatch,
      'enabledUnknownSources': enabledUnknownSources,
      'hasPotentiallyHarmfulApps': hasPotentiallyHarmfulApps,
      'ownerProfileAccount': ownerProfileAccount,
      'ownershipPrivilege': ownershipPrivilege,
      'supportsWorkProfile': supportsWorkProfile,
      'verifiedBoot': verifiedBoot,
      'verifyAppsEnabled': verifyAppsEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ctsProfileMatch: pulumi.decodeInput(
        map['ctsProfileMatch'],
        pulumi.decodeBool,
      ),
      enabledUnknownSources: pulumi.decodeInput(
        map['enabledUnknownSources'],
        pulumi.decodeBool,
      ),
      hasPotentiallyHarmfulApps: pulumi.decodeInput(
        map['hasPotentiallyHarmfulApps'],
        pulumi.decodeBool,
      ),
      ownerProfileAccount: pulumi.decodeInput(
        map['ownerProfileAccount'],
        pulumi.decodeBool,
      ),
      ownershipPrivilege: pulumi.decodeInput(
        map['ownershipPrivilege'],
        pulumi.decodeString,
      ),
      supportsWorkProfile: pulumi.decodeInput(
        map['supportsWorkProfile'],
        pulumi.decodeBool,
      ),
      verifiedBoot: pulumi.decodeInput(map['verifiedBoot'], pulumi.decodeBool),
      verifyAppsEnabled: pulumi.decodeInput(
        map['verifyAppsEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
