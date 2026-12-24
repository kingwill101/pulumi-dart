// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSpringCloudServiceConfigServerGitSettingRepositoryHttpBasicAuth({
  /// The password used to access the HTTP Basic Authentication Git repository server.
  required final pulumi.Input<String> password,

  /// The username used to access the HTTP Basic Authentication Git repository server.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'password': password, 'username': username};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
