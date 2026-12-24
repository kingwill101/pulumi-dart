// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpringCloudServiceConfigServerGitSettingRepositoryHttpBasicAuth({
  /// The password used to access the Git repository server, required when the Git repository server supports HTTP Basic Authentication.
  required final pulumi.Input<String> password,

  /// The username that's used to access the Git repository server, required when the Git repository server supports HTTP Basic Authentication.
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
