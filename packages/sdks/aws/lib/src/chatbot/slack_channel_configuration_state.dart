// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'slack_channel_configuration_timeouts.dart';

/// Input properties used for looking up and filtering SlackChannelConfiguration resources.
class const SlackChannelConfigurationState({
  /// ARN of the Slack channel configuration.
  final pulumi.Input<String?>? chatConfigurationArn,

  /// Name of the Slack channel configuration.
  final pulumi.Input<String?>? configurationName,

  /// List of IAM policy ARNs that are applied as channel guardrails. The AWS managed `AdministratorAccess` policy is applied by default if this is not set.
  final pulumi.Input<List<String>?>? guardrailPolicyArns,

  /// User-defined role that AWS Chatbot assumes. This is not the service-linked role.
  final pulumi.Input<String?>? iamRoleArn,

  /// Logging levels include `ERROR`, `INFO`, or `NONE`.
  final pulumi.Input<String?>? loggingLevel,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the Slack channel. For example, `C07EZ1ABC23`.
  final pulumi.Input<String?>? slackChannelId,

  /// Name of the Slack channel.
  final pulumi.Input<String?>? slackChannelName,

  /// ID of the Slack workspace authorized with AWS Chatbot. For example, `T07EA123LEP`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? slackTeamId,

  /// Name of the Slack team.
  final pulumi.Input<String?>? slackTeamName,

  /// ARNs of the SNS topics that deliver notifications to AWS Chatbot.
  final pulumi.Input<List<String>?>? snsTopicArns,

  /// Map of tags assigned to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<SlackChannelConfigurationTimeouts?>? timeouts,

  /// Enables use of a user role requirement in your chat configuration.
  final pulumi.Input<bool?>? userAuthorizationRequired,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chatConfigurationArn': ?chatConfigurationArn,
      'configurationName': ?configurationName,
      'guardrailPolicyArns': ?guardrailPolicyArns,
      'iamRoleArn': ?iamRoleArn,
      'loggingLevel': ?loggingLevel,
      'region': ?region,
      'slackChannelId': ?slackChannelId,
      'slackChannelName': ?slackChannelName,
      'slackTeamId': ?slackTeamId,
      'slackTeamName': ?slackTeamName,
      'snsTopicArns': ?snsTopicArns,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            SlackChannelConfigurationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'userAuthorizationRequired': ?userAuthorizationRequired,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chatConfigurationArn: pulumi.decodeOptionalInput(
        map['chatConfigurationArn'],
        pulumi.decodeString,
      ),
      configurationName: pulumi.decodeOptionalInput(
        map['configurationName'],
        pulumi.decodeString,
      ),
      guardrailPolicyArns: pulumi.decodeOptionalInput(
        map['guardrailPolicyArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      iamRoleArn: pulumi.decodeOptionalInput(
        map['iamRoleArn'],
        pulumi.decodeString,
      ),
      loggingLevel: pulumi.decodeOptionalInput(
        map['loggingLevel'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      slackChannelId: pulumi.decodeOptionalInput(
        map['slackChannelId'],
        pulumi.decodeString,
      ),
      slackChannelName: pulumi.decodeOptionalInput(
        map['slackChannelName'],
        pulumi.decodeString,
      ),
      slackTeamId: pulumi.decodeOptionalInput(
        map['slackTeamId'],
        pulumi.decodeString,
      ),
      slackTeamName: pulumi.decodeOptionalInput(
        map['slackTeamName'],
        pulumi.decodeString,
      ),
      snsTopicArns: pulumi.decodeOptionalInput(
        map['snsTopicArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        SlackChannelConfigurationTimeouts.fromMap,
      ),
      userAuthorizationRequired: pulumi.decodeOptionalInput(
        map['userAuthorizationRequired'],
        pulumi.decodeBool,
      ),
    );
  }
}
