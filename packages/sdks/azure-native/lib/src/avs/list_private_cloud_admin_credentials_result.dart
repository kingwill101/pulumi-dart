// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listPrivateCloudAdminCredentials.
class const ListPrivateCloudAdminCredentialsResult({
  /// NSX-T Manager password
  final String? nsxtPassword,

  /// NSX-T Manager username
  final String? nsxtUsername,

  /// vCenter admin password
  final String? vcenterPassword,

  /// vCenter admin username
  final String? vcenterUsername,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nsxtPassword': ?nsxtPassword,
      'nsxtUsername': ?nsxtUsername,
      'vcenterPassword': ?vcenterPassword,
      'vcenterUsername': ?vcenterUsername,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nsxtPassword: pulumi.decodeOptional(
        map['nsxtPassword'],
        pulumi.decodeString,
      ),
      nsxtUsername: pulumi.decodeOptional(
        map['nsxtUsername'],
        pulumi.decodeString,
      ),
      vcenterPassword: pulumi.decodeOptional(
        map['vcenterPassword'],
        pulumi.decodeString,
      ),
      vcenterUsername: pulumi.decodeOptional(
        map['vcenterUsername'],
        pulumi.decodeString,
      ),
    );
  }
}
