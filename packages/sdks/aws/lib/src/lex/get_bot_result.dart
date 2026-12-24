// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getBot.
class const GetBotResult({
  /// ARN of the bot.
  final String? arn,

  /// Checksum of the bot used to identify a specific revision of the bot's `$LATEST` version.
  final String? checksum,

  /// If this Amazon Lex Bot is related to a website, program, or other application that is directed or targeted, in whole or in part, to children under age 13 and subject to COPPA.
  final bool? childDirected,

  /// Date that the bot was created.
  final String? createdDate,

  /// Description of the bot.
  final String? description,

  /// When set to true user utterances are sent to Amazon Comprehend for sentiment analysis.
  final bool? detectSentiment,

  /// Set to true if natural language understanding improvements are enabled.
  final bool? enableModelImprovements,

  /// If the `status` is `FAILED`, the reason why the bot failed to build.
  final String? failureReason,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The maximum time in seconds that Amazon Lex retains the data gathered in a conversation.
  final int? idleSessionTtlInSeconds,

  /// Date that the bot was updated.
  final String? lastUpdatedDate,

  /// Target locale for the bot. Any intent used in the bot must be compatible with the locale of the bot.
  final String? locale,

  /// Name of the bot, case sensitive.
  final String? name,

  /// The threshold where Amazon Lex will insert the AMAZON.FallbackIntent, AMAZON.KendraSearchIntent, or both when returning alternative intents in a PostContent or PostText response. AMAZON.FallbackIntent and AMAZON.KendraSearchIntent are only inserted if they are configured for the bot.
  final double? nluIntentConfidenceThreshold,
  final String? region,

  /// Status of the bot.
  final String? status,

  /// Version of the bot. For a new bot, the version is always `$LATEST`.
  final String? version,

  /// Amazon Polly voice ID that the Amazon Lex Bot uses for voice interactions with the user.
  final String? voiceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'checksum': ?checksum,
      'childDirected': ?childDirected,
      'createdDate': ?createdDate,
      'description': ?description,
      'detectSentiment': ?detectSentiment,
      'enableModelImprovements': ?enableModelImprovements,
      'failureReason': ?failureReason,
      'id': ?id,
      'idleSessionTtlInSeconds': ?idleSessionTtlInSeconds,
      'lastUpdatedDate': ?lastUpdatedDate,
      'locale': ?locale,
      'name': ?name,
      'nluIntentConfidenceThreshold': ?nluIntentConfidenceThreshold,
      'region': ?region,
      'status': ?status,
      'version': ?version,
      'voiceId': ?voiceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      checksum: pulumi.decodeOptional(map['checksum'], pulumi.decodeString),
      childDirected: pulumi.decodeOptional(
        map['childDirected'],
        pulumi.decodeBool,
      ),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      detectSentiment: pulumi.decodeOptional(
        map['detectSentiment'],
        pulumi.decodeBool,
      ),
      enableModelImprovements: pulumi.decodeOptional(
        map['enableModelImprovements'],
        pulumi.decodeBool,
      ),
      failureReason: pulumi.decodeOptional(
        map['failureReason'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      idleSessionTtlInSeconds: pulumi.decodeOptional(
        map['idleSessionTtlInSeconds'],
        pulumi.decodeInt,
      ),
      lastUpdatedDate: pulumi.decodeOptional(
        map['lastUpdatedDate'],
        pulumi.decodeString,
      ),
      locale: pulumi.decodeOptional(map['locale'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nluIntentConfidenceThreshold: pulumi.decodeOptional(
        map['nluIntentConfidenceThreshold'],
        pulumi.decodeNumber,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      voiceId: pulumi.decodeOptional(map['voiceId'], pulumi.decodeString),
    );
  }
}
