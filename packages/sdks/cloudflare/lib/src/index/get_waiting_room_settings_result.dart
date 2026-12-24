// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWaitingRoomSettings.
class const GetWaitingRoomSettingsResult({
  /// Identifier.
  final String? id,

  /// Whether to allow verified search engine crawlers to bypass all waiting rooms on this zone.
  /// Verified search engine crawlers will not be tracked or counted by the waiting room system,
  /// and will not appear in waiting room analytics.
  final bool? searchEngineCrawlerBypass,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'searchEngineCrawlerBypass': ?searchEngineCrawlerBypass,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      searchEngineCrawlerBypass: pulumi.decodeOptional(
        map['searchEngineCrawlerBypass'],
        pulumi.decodeBool,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
