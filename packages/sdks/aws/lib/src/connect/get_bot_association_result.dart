// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_bot_association_lex_bot.dart';

/// Result data returned by getBotAssociation.
class const GetBotAssociationResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instanceId,
  final GetBotAssociationLexBot? lexBot,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'instanceId': ?instanceId,
      'lexBot': ?lexBot?.toMap(),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceId: pulumi.decodeOptional(map['instanceId'], pulumi.decodeString),
      lexBot: pulumi.decodeNullableObject(
        map['lexBot'],
        GetBotAssociationLexBot.fromMap,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
