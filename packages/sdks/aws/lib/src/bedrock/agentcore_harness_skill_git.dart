// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_skill_git_auth.dart';

class const AgentcoreHarnessSkillGit({
  /// Authentication configuration for private repositories. See `auth` Block below.
  final pulumi.Input<AgentcoreHarnessSkillGitAuth?>? auth,

  /// Subdirectory within the repository containing the skill.
  final pulumi.Input<String?>? path,

  /// HTTPS URL of the git repository.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auth':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessSkillGitAuth,
            Map<String, dynamic>
          >(auth, (value) => value.toMap()),
      'path': ?path,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auth: pulumi.decodeOptionalObjectInput(
        map['auth'],
        AgentcoreHarnessSkillGitAuth.fromMap,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
