// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreHarnessSkillGitAuth({
  /// ARN of the credential in AgentCore Identity containing the password or personal access token.
  required final pulumi.Input<String> credentialArn,

  /// Username for authentication. Defaults to `oauth2` if not specified.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialArn': credentialArn,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialArn: pulumi.decodeInput(
        map['credentialArn'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
