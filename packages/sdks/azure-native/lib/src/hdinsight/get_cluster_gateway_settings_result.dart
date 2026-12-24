// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getClusterGatewaySettings.
class const GetClusterGatewaySettingsResult({
  /// Indicates whether or not the gateway settings based authorization is enabled.
  final String? isCredentialEnabled,

  /// The gateway settings user password.
  final String? password,

  /// The gateway settings user name.
  final String? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isCredentialEnabled': ?isCredentialEnabled,
      'password': ?password,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isCredentialEnabled: pulumi.decodeOptional(
        map['isCredentialEnabled'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptional(map['password'], pulumi.decodeString),
      userName: pulumi.decodeOptional(map['userName'], pulumi.decodeString),
    );
  }
}
