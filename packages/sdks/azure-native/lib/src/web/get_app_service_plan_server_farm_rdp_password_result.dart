// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAppServicePlanServerFarmRdpPassword.
class const GetAppServicePlanServerFarmRdpPasswordResult({
  /// The RDP password for the server farm.
  final String? rdpPassword,

  /// The RDP password expiry date.
  final String? rdpPasswordExpiry,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rdpPassword': ?rdpPassword,
      'rdpPasswordExpiry': ?rdpPasswordExpiry,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rdpPassword: pulumi.decodeOptional(
        map['rdpPassword'],
        pulumi.decodeString,
      ),
      rdpPasswordExpiry: pulumi.decodeOptional(
        map['rdpPasswordExpiry'],
        pulumi.decodeString,
      ),
    );
  }
}
