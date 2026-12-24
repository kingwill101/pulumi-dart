// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bot_management_ai_agents.dart';
import 'bot_management_stale_zone_configuration.dart';

/// Input properties used for looking up and filtering BotManagement resources.
class const BotManagementState({
  /// Configure blocking behavior for supported personal AI agents.
  final pulumi.Input<BotManagementAiAgents?>? aiAgents,

  /// Temporary migration flag tracking zones opted out of AI bots managed-rule updates.
  final pulumi.Input<bool?>? aiBotsMigrationOptOut,

  /// Enable rule to block AI Scrapers and Crawlers.
  /// Available values: "block", "disabled", "only*on*ad_pages".
  final pulumi.Input<String?>? aiBotsProtection,

  /// Configure robots.txt policy for AI model training bots.
  /// Available values: "disabled", "disallow", "block", "only*on*ad_pages".
  final pulumi.Input<String?>? aiTraining,

  /// Configure robots.txt policy for AI assistant and agent bots.
  /// Available values: "disabled", "block", "only*on*ad_pages".
  final pulumi.Input<String?>? aiUser,

  /// Configure robots.txt policy for AI search bots.
  /// Available values: "disabled", "block", "only*on*ad_pages".
  final pulumi.Input<String?>? aisearch,

  /// Automatically update to the newest bot detection models created by Cloudflare as they are released. [Learn more.](https://developers.cloudflare.com/bots/reference/machine-learning-models#model-versions-and-release-notes)
  final pulumi.Input<bool?>? autoUpdateModel,

  /// Indicates that the bot management cookie can be placed on end user devices accessing the site. Defaults to true
  final pulumi.Input<bool?>? bmCookieEnabled,

  /// Enable Bot Preference Sync for this zone. When enabled, Cloudflare can serve robots.txt content derived from the zone's AI Search, AI User, and AI Training preferences.
  final pulumi.Input<bool?>? botPreferenceSyncEnabled,

  /// Specifies the Robots Access Control License variant to use.
  /// Available values: "off", "policyOnly".
  final pulumi.Input<String?>? cfRobotsVariant,

  /// Enable rule to block content bots. When enabled, blocks automated traffic with low bot scores, excluding safe verified bot categories. Exceptions should be managed via skip rules.
  /// Available values: "block", "disabled".
  final pulumi.Input<String?>? contentBotsProtection,

  /// Enable rule to punish AI Scrapers and Crawlers via a link maze.
  /// Available values: "enabled", "disabled".
  final pulumi.Input<String?>? crawlerProtection,

  /// Use lightweight, invisible JavaScript detections to improve Bot Management. [Learn more about JavaScript Detections](https://developers.cloudflare.com/bots/reference/javascript-detections/).
  final pulumi.Input<bool?>? enableJs,

  /// Whether to enable Bot Fight Mode.
  final pulumi.Input<bool?>? fightMode,

  /// Enable cloudflare managed robots.txt. If an existing robots.txt is detected, then managed robots.txt will be prepended to the existing robots.txt.
  final pulumi.Input<bool?>? isRobotsTxtManaged,

  /// Whether to use JavaScript Detection results submitted through the API for this zone.
  final pulumi.Input<bool?>? jsdApiResultsEnabled,

  /// Whether to optimize Super Bot Fight Mode protections for Wordpress.
  final pulumi.Input<bool?>? optimizeWordpress,

  /// Super Bot Fight Mode (SBFM) action to take on definitely automated requests.
  /// Available values: "allow", "block", "managedChallenge".
  final pulumi.Input<String?>? sbfmDefinitelyAutomated,

  /// Super Bot Fight Mode (SBFM) action to take on likely automated requests.
  /// Available values: "allow", "block", "managedChallenge".
  final pulumi.Input<String?>? sbfmLikelyAutomated,

  /// Super Bot Fight Mode (SBFM) to enable static resource protection.
  /// Enable if static resources on your application need bot protection.
  /// Note: Static resource protection can also result in legitimate traffic being blocked.
  final pulumi.Input<bool?>? sbfmStaticResourceProtection,

  /// Super Bot Fight Mode (SBFM) action to take on verified bots requests.
  /// Available values: "allow", "block".
  final pulumi.Input<String?>? sbfmVerifiedBots,

  /// A read-only field that shows which unauthorized settings are currently active on the zone. These settings typically result from upgrades or downgrades.
  final pulumi.Input<BotManagementStaleZoneConfiguration?>?
  staleZoneConfiguration,

  /// Whether to disable tracking the highest bot score for a session in the Bot Management cookie.
  final pulumi.Input<bool?>? suppressSessionScore,

  /// A read-only field that indicates whether the zone currently is running the latest ML model.
  final pulumi.Input<bool?>? usingLatestModel,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiAgents':
          ?pulumi.Input.mapOptionalInputValue<
            BotManagementAiAgents,
            Map<String, dynamic>
          >(aiAgents, (value) => value.toMap()),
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
      'isRobotsTxtManaged': ?isRobotsTxtManaged,
      'jsdApiResultsEnabled': ?jsdApiResultsEnabled,
      'optimizeWordpress': ?optimizeWordpress,
      'sbfmDefinitelyAutomated': ?sbfmDefinitelyAutomated,
      'sbfmLikelyAutomated': ?sbfmLikelyAutomated,
      'sbfmStaticResourceProtection': ?sbfmStaticResourceProtection,
      'sbfmVerifiedBots': ?sbfmVerifiedBots,
      'staleZoneConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            BotManagementStaleZoneConfiguration,
            Map<String, dynamic>
          >(staleZoneConfiguration, (value) => value.toMap()),
      'suppressSessionScore': ?suppressSessionScore,
      'usingLatestModel': ?usingLatestModel,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aiAgents: pulumi.decodeOptionalObjectInput(
        map['aiAgents'],
        BotManagementAiAgents.fromMap,
      ),
      aiBotsMigrationOptOut: pulumi.decodeOptionalInput(
        map['aiBotsMigrationOptOut'],
        pulumi.decodeBool,
      ),
      aiBotsProtection: pulumi.decodeOptionalInput(
        map['aiBotsProtection'],
        pulumi.decodeString,
      ),
      aiTraining: pulumi.decodeOptionalInput(
        map['aiTraining'],
        pulumi.decodeString,
      ),
      aiUser: pulumi.decodeOptionalInput(map['aiUser'], pulumi.decodeString),
      aisearch: pulumi.decodeOptionalInput(
        map['aisearch'],
        pulumi.decodeString,
      ),
      autoUpdateModel: pulumi.decodeOptionalInput(
        map['autoUpdateModel'],
        pulumi.decodeBool,
      ),
      bmCookieEnabled: pulumi.decodeOptionalInput(
        map['bmCookieEnabled'],
        pulumi.decodeBool,
      ),
      botPreferenceSyncEnabled: pulumi.decodeOptionalInput(
        map['botPreferenceSyncEnabled'],
        pulumi.decodeBool,
      ),
      cfRobotsVariant: pulumi.decodeOptionalInput(
        map['cfRobotsVariant'],
        pulumi.decodeString,
      ),
      contentBotsProtection: pulumi.decodeOptionalInput(
        map['contentBotsProtection'],
        pulumi.decodeString,
      ),
      crawlerProtection: pulumi.decodeOptionalInput(
        map['crawlerProtection'],
        pulumi.decodeString,
      ),
      enableJs: pulumi.decodeOptionalInput(map['enableJs'], pulumi.decodeBool),
      fightMode: pulumi.decodeOptionalInput(
        map['fightMode'],
        pulumi.decodeBool,
      ),
      isRobotsTxtManaged: pulumi.decodeOptionalInput(
        map['isRobotsTxtManaged'],
        pulumi.decodeBool,
      ),
      jsdApiResultsEnabled: pulumi.decodeOptionalInput(
        map['jsdApiResultsEnabled'],
        pulumi.decodeBool,
      ),
      optimizeWordpress: pulumi.decodeOptionalInput(
        map['optimizeWordpress'],
        pulumi.decodeBool,
      ),
      sbfmDefinitelyAutomated: pulumi.decodeOptionalInput(
        map['sbfmDefinitelyAutomated'],
        pulumi.decodeString,
      ),
      sbfmLikelyAutomated: pulumi.decodeOptionalInput(
        map['sbfmLikelyAutomated'],
        pulumi.decodeString,
      ),
      sbfmStaticResourceProtection: pulumi.decodeOptionalInput(
        map['sbfmStaticResourceProtection'],
        pulumi.decodeBool,
      ),
      sbfmVerifiedBots: pulumi.decodeOptionalInput(
        map['sbfmVerifiedBots'],
        pulumi.decodeString,
      ),
      staleZoneConfiguration: pulumi.decodeOptionalObjectInput(
        map['staleZoneConfiguration'],
        BotManagementStaleZoneConfiguration.fromMap,
      ),
      suppressSessionScore: pulumi.decodeOptionalInput(
        map['suppressSessionScore'],
        pulumi.decodeBool,
      ),
      usingLatestModel: pulumi.decodeOptionalInput(
        map['usingLatestModel'],
        pulumi.decodeBool,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
