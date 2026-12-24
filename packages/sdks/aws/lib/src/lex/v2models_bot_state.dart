// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_bot_data_privacy.dart';
import 'v2models_bot_member.dart';
import 'v2models_bot_timeouts.dart';

/// Input properties used for looking up and filtering V2modelsBot resources.
class const V2modelsBotState({
  final pulumi.Input<String?>? arn,

  /// Provides information on additional privacy protections Amazon Lex should use with the bot's data. See `dataPrivacy`
  final pulumi.Input<List<V2modelsBotDataPrivacy>?>? dataPrivacies,

  /// Description of the bot. It appears in lists to help you identify a particular bot.
  final pulumi.Input<String?>? description,

  /// Time, in seconds, that Amazon Lex should keep information about a user's conversation with the bot. You can specify between 60 (1 minute) and 86,400 (24 hours) seconds.
  final pulumi.Input<int?>? idleSessionTtlInSeconds,

  /// List of bot members in a network to be created. See `botMembers`.
  final pulumi.Input<List<V2modelsBotMember>?>? members,

  /// Name of the bot. The bot name must be unique in the account that creates the bot. Type String. Length Constraints: Minimum length of 1. Maximum length of 100.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of an IAM role that has permission to access the bot.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? roleArn,

  /// List of tags to add to the bot. You can only add tags when you create a bot.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// List of tags to add to the test alias for a bot. You can only add tags when you create a bot.
  final pulumi.Input<Map<String, String>?>? testBotAliasTags,
  final pulumi.Input<V2modelsBotTimeouts?>? timeouts,

  /// Type of a bot to create. Possible values are `"Bot"` and `"BotNetwork"`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'dataPrivacies':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2modelsBotDataPrivacy>,
            List<Map<String, dynamic>>
          >(
            dataPrivacies,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsBotDataPrivacy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'idleSessionTtlInSeconds': ?idleSessionTtlInSeconds,
      'members':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2modelsBotMember>,
            List<Map<String, dynamic>>
          >(
            members,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsBotMember,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'region': ?region,
      'roleArn': ?roleArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'testBotAliasTags': ?testBotAliasTags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsBotTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      dataPrivacies: pulumi.decodeOptionalInput(
        map['dataPrivacies'],
        (value) =>
            pulumi.decodeObjectList(value, V2modelsBotDataPrivacy.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      idleSessionTtlInSeconds: pulumi.decodeOptionalInput(
        map['idleSessionTtlInSeconds'],
        pulumi.decodeInt,
      ),
      members: pulumi.decodeOptionalInput(
        map['members'],
        (value) => pulumi.decodeObjectList(value, V2modelsBotMember.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      testBotAliasTags: pulumi.decodeOptionalInput(
        map['testBotAliasTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        V2modelsBotTimeouts.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
