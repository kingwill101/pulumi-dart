// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'teams_channel_configuration_timeouts.dart';

/// Input properties used for looking up and filtering TeamsChannelConfiguration resources.
class const TeamsChannelConfigurationState({
  /// ID of the Microsoft Teams channel.
  final pulumi.Input<String?>? channelId,

  /// Name of the Microsoft Teams channel.
  final pulumi.Input<String?>? channelName,

  /// ARN of the Microsoft Teams channel configuration.
  final pulumi.Input<String?>? chatConfigurationArn,

  /// Name of the Microsoft Teams channel configuration.
  final pulumi.Input<String?>? configurationName,

  /// List of IAM policy ARNs that are applied as channel guardrails. The AWS managed `AdministratorAccess` policy is applied by default if this is not set.
  final pulumi.Input<List<String>?>? guardrailPolicyArns,

  /// ARN of the IAM role that defines the permissions for AWS Chatbot. This is a user-defined role that AWS Chatbot will assume. This is not the service-linked role.
  final pulumi.Input<String?>? iamRoleArn,

  /// Logging levels include `ERROR`, `INFO`, or `NONE`.
  final pulumi.Input<String?>? loggingLevel,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARNs of the SNS topics that deliver notifications to AWS Chatbot.
  final pulumi.Input<List<String>?>? snsTopicArns,

  /// Map of tags assigned to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ID of the Microsoft Team authorized with AWS Chatbot. To get the team ID, you must perform the initial authorization flow with Microsoft Teams in the AWS Chatbot console. Then you can copy and paste the team ID from the console.
  final pulumi.Input<String?>? teamId,

  /// Name of the Microsoft Teams team.
  final pulumi.Input<String?>? teamName,

  /// ID of the Microsoft Teams tenant.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? tenantId,
  final pulumi.Input<TeamsChannelConfigurationTimeouts?>? timeouts,

  /// Enables use of a user role requirement in your chat configuration.
  final pulumi.Input<bool?>? userAuthorizationRequired,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelId': ?channelId,
      'channelName': ?channelName,
      'chatConfigurationArn': ?chatConfigurationArn,
      'configurationName': ?configurationName,
      'guardrailPolicyArns': ?guardrailPolicyArns,
      'iamRoleArn': ?iamRoleArn,
      'loggingLevel': ?loggingLevel,
      'region': ?region,
      'snsTopicArns': ?snsTopicArns,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'teamId': ?teamId,
      'teamName': ?teamName,
      'tenantId': ?tenantId,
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
      channelId: pulumi.decodeOptionalInput(
        map['channelId'],
        pulumi.decodeString,
      ),
      channelName: pulumi.decodeOptionalInput(
        map['channelName'],
        pulumi.decodeString,
      ),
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
      teamId: pulumi.decodeOptionalInput(map['teamId'], pulumi.decodeString),
      teamName: pulumi.decodeOptionalInput(
        map['teamName'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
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
