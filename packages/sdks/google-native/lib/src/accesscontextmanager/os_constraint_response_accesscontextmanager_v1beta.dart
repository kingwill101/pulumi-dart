// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A restriction on the OS type and version of devices making requests.
class const OsConstraintResponseAccesscontextmanagerV1beta({
  /// The minimum allowed OS version. If not set, any version of this OS satisfies the constraint. Format: `"major.minor.patch"`. Examples: `"10.5.301"`, `"9.2.1"`.
  required final pulumi.Input<String> minimumVersion,

  /// The allowed OS type.
  required final pulumi.Input<String> osType,

  /// Only allows requests from devices with a verified Chrome OS. Verifications includes requirements that the device is enterprise-managed, conformant to domain policies, and the caller has permission to call the API targeted by the request.
  required final pulumi.Input<bool> requireVerifiedChromeOs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minimumVersion': minimumVersion,
      'osType': osType,
      'requireVerifiedChromeOs': requireVerifiedChromeOs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minimumVersion: pulumi.decodeInput(
        map['minimumVersion'],
        pulumi.decodeString,
      ),
      osType: pulumi.decodeInput(map['osType'], pulumi.decodeString),
      requireVerifiedChromeOs: pulumi.decodeInput(
        map['requireVerifiedChromeOs'],
        pulumi.decodeBool,
      ),
    );
  }
}
