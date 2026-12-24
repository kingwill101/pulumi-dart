// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssh_profile.dart';

/// The ssh username, password, and ssh public key.
class const LinuxOperatingSystemProfile({
  /// The password.
  final pulumi.Input<String?>? password,

  /// The SSH profile.
  final pulumi.Input<SshProfile?>? sshProfile,

  /// The username.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password': ?password,
      'sshProfile':
          ?pulumi.Input.mapOptionalInputValue<SshProfile, Map<String, dynamic>>(
            sshProfile,
            (value) => value.toMap(),
          ),
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      sshProfile: pulumi.decodeOptionalObjectInput(
        map['sshProfile'],
        SshProfile.fromMap,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
