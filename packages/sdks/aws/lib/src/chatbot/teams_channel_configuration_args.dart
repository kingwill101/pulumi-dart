// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'teams_channel_configuration_timeouts.dart';

/// {@template pulumi_chatbot_teams_channel_configuration_teams_channel_configuration_args_doc}
/// The set of arguments for TeamsChannelConfiguration.
/// {@endtemplate}
/// {@macro pulumi_chatbot_teams_channel_configuration_teams_channel_configuration_args_doc}
class const TeamsChannelConfigurationArgs({
  /// ID of the Microsoft Teams channel.
  required final pulumi.Input<String> channelId,

  /// Name of the Microsoft Teams channel.
  final pulumi.Input<String?>? channelName,

  /// Name of the Microsoft Teams channel configuration.
  required final pulumi.Input<String> configurationName,

  /// List of IAM policy ARNs that are applied as channel guardrails. The AWS managed `AdministratorAccess` policy is applied by default if this is not set.
  final pulumi.Input<List<String>?>? guardrailPolicyArns,

  /// ARN of the IAM role that defines the permissions for AWS Chatbot. This is a user-defined role that AWS Chatbot will assume. This is not the service-linked role.
  required final pulumi.Input<String> iamRoleArn,

  /// Logging levels include `ERROR`, `INFO`, or `NONE`.
  final pulumi.Input<String?>? loggingLevel,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARNs of the SNS topics that deliver notifications to AWS Chatbot.
  final pulumi.Input<List<String>?>? snsTopicArns,

  /// Map of tags assigned to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// ID of the Microsoft Team authorized with AWS Chatbot. To get the team ID, you must perform the initial authorization flow with Microsoft Teams in the AWS Chatbot console. Then you can copy and paste the team ID from the console.
  required final pulumi.Input<String> teamId,

  /// Name of the Microsoft Teams team.
  final pulumi.Input<String?>? teamName,

  /// ID of the Microsoft Teams tenant.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> tenantId,
  final pulumi.Input<TeamsChannelConfigurationTimeouts?>? timeouts,

  /// Enables use of a user role requirement in your chat configuration.
  final pulumi.Input<bool?>? userAuthorizationRequired,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelId': channelId,
      'channelName': ?channelName,
      'configurationName': configurationName,
      'guardrailPolicyArns': ?guardrailPolicyArns,
      'iamRoleArn': iamRoleArn,
      'loggingLevel': ?loggingLevel,
      'region': ?region,
      'snsTopicArns': ?snsTopicArns,
      'tags': ?tags,
      'teamId': teamId,
      'teamName': ?teamName,
      'tenantId': tenantId,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            TeamsChannelConfigurationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'userAuthorizationRequired': ?userAuthorizationRequired,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelId: pulumi.decodeInput(map['channelId'], pulumi.decodeString),
      channelName: pulumi.decodeOptionalInput(
        map['channelName'],
        pulumi.decodeString,
      ),
      configurationName: pulumi.decodeInput(
        map['configurationName'],
        pulumi.decodeString,
      ),
      guardrailPolicyArns: pulumi.decodeOptionalInput(
        map['guardrailPolicyArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      iamRoleArn: pulumi.decodeInput(map['iamRoleArn'], pulumi.decodeString),
      loggingLevel: pulumi.decodeOptionalInput(
        map['loggingLevel'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      snsTopicArns: pulumi.decodeOptionalInput(
        map['snsTopicArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      teamId: pulumi.decodeInput(map['teamId'], pulumi.decodeString),
      teamName: pulumi.decodeOptionalInput(
        map['teamName'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        TeamsChannelConfigurationTimeouts.fromMap,
      ),
      userAuthorizationRequired: pulumi.decodeOptionalInput(
        map['userAuthorizationRequired'],
        pulumi.decodeBool,
      ),
    );
  }
}
