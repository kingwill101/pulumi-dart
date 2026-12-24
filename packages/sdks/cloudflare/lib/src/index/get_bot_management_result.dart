// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_bot_management_ai_agents.dart';
import 'get_bot_management_stale_zone_configuration.dart';

/// Result data returned by getBotManagement.
class const GetBotManagementResult({
  /// Configure blocking behavior for supported personal AI agents.
  final GetBotManagementAiAgents? aiAgents,

  /// Temporary migration flag tracking zones opted out of AI bots managed-rule updates.
  final bool? aiBotsMigrationOptOut,

  /// Enable rule to block AI Scrapers and Crawlers.
  /// Available values: "block", "disabled", "only*on*ad_pages".
  final String? aiBotsProtection,

  /// Configure robots.txt policy for AI model training bots.
  /// Available values: "disabled", "disallow", "block", "only*on*ad_pages".
  final String? aiTraining,

  /// Configure robots.txt policy for AI assistant and agent bots.
  /// Available values: "disabled", "block", "only*on*ad_pages".
  final String? aiUser,

  /// Configure robots.txt policy for AI search bots.
  /// Available values: "disabled", "block", "only*on*ad_pages".
  final String? aisearch,

  /// Automatically update to the newest bot detection models created by Cloudflare as they are released. [Learn more.](https://developers.cloudflare.com/bots/reference/machine-learning-models#model-versions-and-release-notes)
  final bool? autoUpdateModel,

  /// Indicates that the bot management cookie can be placed on end user devices accessing the site. Defaults to true
  final bool? bmCookieEnabled,

  /// Enable Bot Preference Sync for this zone. When enabled, Cloudflare can serve robots.txt content derived from the zone's AI Search, AI User, and AI Training preferences.
  final bool? botPreferenceSyncEnabled,

  /// Specifies the Robots Access Control License variant to use.
  /// Available values: "off", "policyOnly".
  final String? cfRobotsVariant,

  /// Enable rule to block content bots. When enabled, blocks automated traffic with low bot scores, excluding safe verified bot categories. Exceptions should be managed via skip rules.
  /// Available values: "block", "disabled".
  final String? contentBotsProtection,

  /// Enable rule to punish AI Scrapers and Crawlers via a link maze.
  /// Available values: "enabled", "disabled".
  final String? crawlerProtection,

  /// Use lightweight, invisible JavaScript detections to improve Bot Management. [Learn more about JavaScript Detections](https://developers.cloudflare.com/bots/reference/javascript-detections/).
  final bool? enableJs,

  /// Whether to enable Bot Fight Mode.
  final bool? fightMode,

  /// Identifier.
  final String? id,

  /// Enable cloudflare managed robots.txt. If an existing robots.txt is detected, then managed robots.txt will be prepended to the existing robots.txt.
  final bool? isRobotsTxtManaged,

  /// Whether to use JavaScript Detection results submitted through the API for this zone.
  final bool? jsdApiResultsEnabled,

  /// Whether to optimize Super Bot Fight Mode protections for Wordpress.
  final bool? optimizeWordpress,

  /// Super Bot Fight Mode (SBFM) action to take on definitely automated requests.
  /// Available values: "allow", "block", "managedChallenge".
  final String? sbfmDefinitelyAutomated,

  /// Super Bot Fight Mode (SBFM) action to take on likely automated requests.
  /// Available values: "allow", "block", "managedChallenge".
  final String? sbfmLikelyAutomated,

  /// Super Bot Fight Mode (SBFM) to enable static resource protection.
  /// Enable if static resources on your application need bot protection.
  /// Note: Static resource protection can also result in legitimate traffic being blocked.
  final bool? sbfmStaticResourceProtection,

  /// Super Bot Fight Mode (SBFM) action to take on verified bots requests.
  /// Available values: "allow", "block".
  final String? sbfmVerifiedBots,

  /// A read-only field that shows which unauthorized settings are currently active on the zone. These settings typically result from upgrades or downgrades.
  final GetBotManagementStaleZoneConfiguration? staleZoneConfiguration,

  /// Whether to disable tracking the highest bot score for a session in the Bot Management cookie.
  final bool? suppressSessionScore,

  /// A read-only field that indicates whether the zone currently is running the latest ML model.
  final bool? usingLatestModel,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiAgents': ?aiAgents?.toMap(),
      'aiBotsMigrationOptOut': ?aiBotsMigrationOptOut,
      'aiBotsProtection': ?aiBotsProtection,
      'aiTraining': ?aiTraining,
      'aiUser': ?aiUser,
      'aisearch': ?aisearch,
      'autoUpdateModel': ?autoUpdateModel,
      'bmCookieEnabled': ?bmCookieEnabled,
      'botPreferenceSyncEnabled': ?botPreferenceSyncEnabled,
      'cfRobotsVariant': ?cfRobotsVariant,
      'contentBotsProtection': ?contentBotsProtection,
      'crawlerProtection': ?crawlerProtection,
      'enableJs': ?enableJs,
      'fightMode': ?fightMode,
      'id': ?id,
      'isRobotsTxtManaged': ?isRobotsTxtManaged,
      'jsdApiResultsEnabled': ?jsdApiResultsEnabled,
      'optimizeWordpress': ?optimizeWordpress,
      'sbfmDefinitelyAutomated': ?sbfmDefinitelyAutomated,
      'sbfmLikelyAutomated': ?sbfmLikelyAutomated,
      'sbfmStaticResourceProtection': ?sbfmStaticResourceProtection,
      'sbfmVerifiedBots': ?sbfmVerifiedBots,
      'staleZoneConfiguration': ?staleZoneConfiguration?.toMap(),
      'suppressSessionScore': ?suppressSessionScore,
      'usingLatestModel': ?usingLatestModel,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aiAgents: pulumi.decodeNullableObject(
        map['aiAgents'],
        GetBotManagementAiAgents.fromMap,
      ),
      aiBotsMigrationOptOut: pulumi.decodeOptional(
        map['aiBotsMigrationOptOut'],
        pulumi.decodeBool,
      ),
      aiBotsProtection: pulumi.decodeOptional(
        map['aiBotsProtection'],
        pulumi.decodeString,
      ),
      aiTraining: pulumi.decodeOptional(map['aiTraining'], pulumi.decodeString),
      aiUser: pulumi.decodeOptional(map['aiUser'], pulumi.decodeString),
      aisearch: pulumi.decodeOptional(map['aisearch'], pulumi.decodeString),
      autoUpdateModel: pulumi.decodeOptional(
        map['autoUpdateModel'],
        pulumi.decodeBool,
      ),
      bmCookieEnabled: pulumi.decodeOptional(
        map['bmCookieEnabled'],
        pulumi.decodeBool,
      ),
      botPreferenceSyncEnabled: pulumi.decodeOptional(
        map['botPreferenceSyncEnabled'],
        pulumi.decodeBool,
      ),
      cfRobotsVariant: pulumi.decodeOptional(
        map['cfRobotsVariant'],
        pulumi.decodeString,
      ),
      contentBotsProtection: pulumi.decodeOptional(
        map['contentBotsProtection'],
        pulumi.decodeString,
      ),
      crawlerProtection: pulumi.decodeOptional(
        map['crawlerProtection'],
        pulumi.decodeString,
      ),
      enableJs: pulumi.decodeOptional(map['enableJs'], pulumi.decodeBool),
      fightMode: pulumi.decodeOptional(map['fightMode'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isRobotsTxtManaged: pulumi.decodeOptional(
        map['isRobotsTxtManaged'],
        pulumi.decodeBool,
      ),
      jsdApiResultsEnabled: pulumi.decodeOptional(
        map['jsdApiResultsEnabled'],
        pulumi.decodeBool,
      ),
      optimizeWordpress: pulumi.decodeOptional(
        map['optimizeWordpress'],
        pulumi.decodeBool,
      ),
      sbfmDefinitelyAutomated: pulumi.decodeOptional(
        map['sbfmDefinitelyAutomated'],
        pulumi.decodeString,
      ),
      sbfmLikelyAutomated: pulumi.decodeOptional(
        map['sbfmLikelyAutomated'],
        pulumi.decodeString,
      ),
      sbfmStaticResourceProtection: pulumi.decodeOptional(
        map['sbfmStaticResourceProtection'],
        pulumi.decodeBool,
      ),
      sbfmVerifiedBots: pulumi.decodeOptional(
        map['sbfmVerifiedBots'],
        pulumi.decodeString,
      ),
      staleZoneConfiguration: pulumi.decodeNullableObject(
        map['staleZoneConfiguration'],
        GetBotManagementStaleZoneConfiguration.fromMap,
      ),
      suppressSessionScore: pulumi.decodeOptional(
        map['suppressSessionScore'],
        pulumi.decodeBool,
      ),
      usingLatestModel: pulumi.decodeOptional(
        map['usingLatestModel'],
        pulumi.decodeBool,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
