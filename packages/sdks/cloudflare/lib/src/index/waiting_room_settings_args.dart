// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_waiting_room_settings_waiting_room_settings_args_doc}
/// The set of arguments for WaitingRoomSettings.
/// {@endtemplate}
/// {@macro pulumi_index_waiting_room_settings_waiting_room_settings_args_doc}
class const WaitingRoomSettingsArgs({
  /// Whether to allow verified search engine crawlers to bypass all waiting rooms on this zone.
  /// Verified search engine crawlers will not be tracked or counted by the waiting room system,
  /// and will not appear in waiting room analytics.
  final pulumi.Input<bool?>? searchEngineCrawlerBypass,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'searchEngineCrawlerBypass': ?searchEngineCrawlerBypass,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      searchEngineCrawlerBypass: pulumi.decodeOptionalInput(
        map['searchEngineCrawlerBypass'],
        pulumi.decodeBool,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
