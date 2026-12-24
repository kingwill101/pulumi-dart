// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SMB storage properties
class const SmbStorageResponse({
  /// Access mode for storage
  final pulumi.Input<String?>? accessMode,

  /// The domain name for the user.
  final pulumi.Input<String?>? domain,

  /// The host name or IP address of the SMB server.
  final pulumi.Input<String?>? host,

  /// The password for the user.
  final pulumi.Input<String?>? password,

  /// The path to the SMB shared folder.
  final pulumi.Input<String?>? shareName,

  /// The user to log on to the SMB server.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessMode': ?accessMode,
      'domain': ?domain,
      'host': ?host,
      'password': ?password,
      'shareName': ?shareName,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessMode: pulumi.decodeOptionalInput(
        map['accessMode'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      shareName: pulumi.decodeOptionalInput(
        map['shareName'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
