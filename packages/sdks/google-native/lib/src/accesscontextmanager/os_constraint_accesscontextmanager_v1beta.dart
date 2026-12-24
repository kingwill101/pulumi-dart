// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'os_constraint_os_type_accesscontextmanager_v1beta.dart';

/// A restriction on the OS type and version of devices making requests.
class const OsConstraintAccesscontextmanagerV1beta({
  /// The minimum allowed OS version. If not set, any version of this OS satisfies the constraint. Format: `"major.minor.patch"`. Examples: `"10.5.301"`, `"9.2.1"`.
  final pulumi.Input<String?>? minimumVersion,

  /// The allowed OS type.
  required final pulumi.Input<OsConstraintOsTypeAccesscontextmanagerV1beta>
  osType,

  /// Only allows requests from devices with a verified Chrome OS. Verifications includes requirements that the device is enterprise-managed, conformant to domain policies, and the caller has permission to call the API targeted by the request.
  final pulumi.Input<bool?>? requireVerifiedChromeOs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minimumVersion': ?minimumVersion,
      'osType':
          pulumi.Input.mapInputValue<
            OsConstraintOsTypeAccesscontextmanagerV1beta,
            String
          >(osType, (value) => value.wireValue),
      'requireVerifiedChromeOs': ?requireVerifiedChromeOs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minimumVersion: pulumi.decodeOptionalInput(
        map['minimumVersion'],
        pulumi.decodeString,
      ),
      osType: pulumi.decodeEnumInput(
        map['osType'],
        OsConstraintOsTypeAccesscontextmanagerV1beta.fromValue,
      ),
      requireVerifiedChromeOs: pulumi.decodeOptionalInput(
        map['requireVerifiedChromeOs'],
        pulumi.decodeBool,
      ),
    );
  }
}
