// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccessLevelBasicConditionDevicePolicyOsConstraint({
  /// The minimum allowed OS version. If not set, any version
  /// of this OS satisfies the constraint.
  /// Format: "major.minor.patch" such as "10.5.301", "9.2.1".
  final pulumi.Input<String?>? minimumVersion,

  /// The operating system type of the device.
  /// Possible values are: `OS_UNSPECIFIED`, `DESKTOP_MAC`, `DESKTOP_WINDOWS`, `DESKTOP_LINUX`, `DESKTOP_CHROME_OS`, `ANDROID`, `IOS`.
  required final pulumi.Input<String> osType,

  /// If you specify DESKTOP_CHROME_OS for osType, you can optionally include requireVerifiedChromeOs to require Chrome Verified Access.
  final pulumi.Input<bool?>? requireVerifiedChromeOs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minimumVersion': ?minimumVersion,
      'osType': osType,
      'requireVerifiedChromeOs': ?requireVerifiedChromeOs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minimumVersion: pulumi.decodeOptionalInput(
        map['minimumVersion'],
        pulumi.decodeString,
      ),
      osType: pulumi.decodeInput(map['osType'], pulumi.decodeString),
      requireVerifiedChromeOs: pulumi.decodeOptionalInput(
        map['requireVerifiedChromeOs'],
        pulumi.decodeBool,
      ),
    );
  }
}
