// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bot_association_lex_bot.dart';

/// {@template pulumi_connect_bot_association_bot_association_args_doc}
/// The set of arguments for BotAssociation.
/// {@endtemplate}
/// {@macro pulumi_connect_bot_association_bot_association_args_doc}
class const BotAssociationArgs({
  /// The identifier of the Amazon Connect instance. You can find the instanceId in the ARN of the instance.
  required final pulumi.Input<String> instanceId,

  /// Configuration information of an Amazon Lex (V1) bot. Detailed below.
  required final pulumi.Input<BotAssociationLexBot> lexBot,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceId': instanceId,
      'lexBot':
          pulumi.Input.mapInputValue<
            BotAssociationLexBot,
            Map<String, dynamic>
          >(lexBot, (value) => value.toMap()),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      lexBot: pulumi.decodeObjectInput(
        map['lexBot'],
        BotAssociationLexBot.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
