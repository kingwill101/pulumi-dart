// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_skill_aws_skills.dart';
import 'agentcore_harness_skill_git.dart';
import 'agentcore_harness_skill_s3.dart';

class const AgentcoreHarnessSkill({
  /// AWS Skills baked into the harness's underlying runtime. See `awsSkills` Block below.
  final pulumi.Input<AgentcoreHarnessSkillAwsSkills?>? awsSkills,

  /// Git repository source for the skill. See `git` Block below.
  final pulumi.Input<AgentcoreHarnessSkillGit?>? git,

  /// Path to the skill.
  final pulumi.Input<String?>? path,

  /// S3 source for the skill. See `s3` Block below.
  final pulumi.Input<AgentcoreHarnessSkillS3?>? s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsSkills':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessSkillAwsSkills,
            Map<String, dynamic>
          >(awsSkills, (value) => value.toMap()),
      'git':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessSkillGit,
            Map<String, dynamic>
          >(git, (value) => value.toMap()),
      'path': ?path,
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessSkillS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsSkills: pulumi.decodeOptionalObjectInput(
        map['awsSkills'],
        AgentcoreHarnessSkillAwsSkills.fromMap,
      ),
      git: pulumi.decodeOptionalObjectInput(
        map['git'],
        AgentcoreHarnessSkillGit.fromMap,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        AgentcoreHarnessSkillS3.fromMap,
      ),
    );
  }
}
