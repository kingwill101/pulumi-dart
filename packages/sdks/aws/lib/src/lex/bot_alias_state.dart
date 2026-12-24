// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bot_alias_conversation_logs.dart';

/// Input properties used for looking up and filtering BotAlias resources.
class const BotAliasState({
  /// The ARN of the bot alias.
  final pulumi.Input<String?>? arn,

  /// The name of the bot.
  final pulumi.Input<String?>? botName,

  /// The version of the bot.
  final pulumi.Input<String?>? botVersion,

  /// Checksum of the bot alias.
  final pulumi.Input<String?>? checksum,

  /// The settings that determine how Amazon Lex uses conversation logs for the alias. Attributes are documented under conversation_logs.
  final pulumi.Input<BotAliasConversationLogs?>? conversationLogs,

  /// The date that the bot alias was created.
  final pulumi.Input<String?>? createdDate,

  /// A description of the alias. Must be less than or equal to 200 characters in length.
  final pulumi.Input<String?>? description,

  /// The date that the bot alias was updated. When you create a resource, the creation date and the last updated date are the same.
  final pulumi.Input<String?>? lastUpdatedDate,

  /// The name of the alias. The name is not case sensitive. Must be less than or equal to 100 characters in length.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'botName': ?botName,
      'botVersion': ?botVersion,
      'checksum': ?checksum,
      'conversationLogs':
          ?pulumi.Input.mapOptionalInputValue<
            BotAliasConversationLogs,
            Map<String, dynamic>
          >(conversationLogs, (value) => value.toMap()),
      'createdDate': ?createdDate,
      'description': ?description,
      'lastUpdatedDate': ?lastUpdatedDate,
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      botName: pulumi.decodeOptionalInput(map['botName'], pulumi.decodeString),
      botVersion: pulumi.decodeOptionalInput(
        map['botVersion'],
        pulumi.decodeString,
      ),
      checksum: pulumi.decodeOptionalInput(
        map['checksum'],
        pulumi.decodeString,
      ),
      conversationLogs: pulumi.decodeOptionalObjectInput(
        map['conversationLogs'],
        BotAliasConversationLogs.fromMap,
      ),
      createdDate: pulumi.decodeOptionalInput(
        map['createdDate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      lastUpdatedDate: pulumi.decodeOptionalInput(
        map['lastUpdatedDate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
