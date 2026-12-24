// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderAssumeRole({
  /// The duration, between 15 minutes and 12 hours, of the role session. Valid time units are ns, us (or µs), ms, s, h, or m.
  final pulumi.Input<String?>? duration,

  /// A unique identifier that might be required when you assume a role in another account.
  final pulumi.Input<String?>? externalId,

  /// IAM Policy JSON describing further restricting permissions for the IAM Role being assumed.
  final pulumi.Input<String?>? policy,

  /// Amazon Resource Names (ARNs) of IAM Policies describing further restricting permissions for the IAM Role being assumed.
  final pulumi.Input<List<String>?>? policyArns,

  /// Amazon Resource Name (ARN) of an IAM Role to assume prior to making API calls.
  final pulumi.Input<String?>? roleArn,

  /// An identifier for the assumed role session.
  final pulumi.Input<String?>? sessionName,

  /// Source identity specified by the principal assuming the role.
  final pulumi.Input<String?>? sourceIdentity,

  /// Assume role session tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Assume role session tag keys to pass to any subsequent sessions.
  final pulumi.Input<List<String>?>? transitiveTagKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'duration': ?duration,
      'externalId': ?externalId,
      'policy': ?policy,
      'policyArns': ?policyArns,
      'roleArn': ?roleArn,
      'sessionName': ?sessionName,
      'sourceIdentity': ?sourceIdentity,
      'tags': ?tags,
      'transitiveTagKeys': ?transitiveTagKeys,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      externalId: pulumi.decodeOptionalInput(
        map['externalId'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      policyArns: pulumi.decodeOptionalInput(
        map['policyArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      sessionName: pulumi.decodeOptionalInput(
        map['sessionName'],
        pulumi.decodeString,
      ),
      sourceIdentity: pulumi.decodeOptionalInput(
        map['sourceIdentity'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitiveTagKeys: pulumi.decodeOptionalInput(
        map['transitiveTagKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
