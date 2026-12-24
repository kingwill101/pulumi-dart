// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bot_alias_conversation_logs.dart';

/// {@template pulumi_lex_bot_alias_bot_alias_args_doc}
/// The set of arguments for BotAlias.
/// {@endtemplate}
/// {@macro pulumi_lex_bot_alias_bot_alias_args_doc}
class const BotAliasArgs({
  /// The name of the bot.
  required final pulumi.Input<String> botName,

  /// The version of the bot.
  required final pulumi.Input<String> botVersion,

  /// The settings that determine how Amazon Lex uses conversation logs for the alias. Attributes are documented under conversation_logs.
  final pulumi.Input<BotAliasConversationLogs?>? conversationLogs,

  /// A description of the alias. Must be less than or equal to 200 characters in length.
  final pulumi.Input<String?>? description,

  /// The name of the alias. The name is not case sensitive. Must be less than or equal to 100 characters in length.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'botName': botName,
      'botVersion': botVersion,
      'conversationLogs':
          ?pulumi.Input.mapOptionalInputValue<
            BotAliasConversationLogs,
            Map<String, dynamic>
          >(conversationLogs, (value) => value.toMap()),
      'description': ?description,
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      botName: pulumi.decodeInput(map['botName'], pulumi.decodeString),
      botVersion: pulumi.decodeInput(map['botVersion'], pulumi.decodeString),
      conversationLogs: pulumi.decodeOptionalObjectInput(
        map['conversationLogs'],
        BotAliasConversationLogs.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
