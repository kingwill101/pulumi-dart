// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BotManagementStaleZoneConfiguration({
  /// Indicates that the zone's Bot Fight Mode is turned on.
  final pulumi.Input<bool?>? fightMode,

  /// Indicates that the zone's wordpress optimization for SBFM is turned on.
  final pulumi.Input<bool?>? optimizeWordpress,

  /// Indicates that the zone's definitely automated requests are being blocked or challenged.
  final pulumi.Input<String?>? sbfmDefinitelyAutomated,

  /// Indicates that the zone's likely automated requests are being blocked or challenged.
  final pulumi.Input<String?>? sbfmLikelyAutomated,

  /// Indicates that the zone's static resource protection is turned on.
  final pulumi.Input<String?>? sbfmStaticResourceProtection,

  /// Indicates that the zone's verified bot requests are being blocked.
  final pulumi.Input<String?>? sbfmVerifiedBots,

  /// Indicates that the zone's session score tracking is disabled.
  final pulumi.Input<bool?>? suppressSessionScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fightMode': ?fightMode,
      'optimizeWordpress': ?optimizeWordpress,
      'sbfmDefinitelyAutomated': ?sbfmDefinitelyAutomated,
      'sbfmLikelyAutomated': ?sbfmLikelyAutomated,
      'sbfmStaticResourceProtection': ?sbfmStaticResourceProtection,
      'sbfmVerifiedBots': ?sbfmVerifiedBots,
      'suppressSessionScore': ?suppressSessionScore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fightMode: pulumi.decodeOptionalInput(
        map['fightMode'],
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
        pulumi.decodeString,
      ),
      sbfmVerifiedBots: pulumi.decodeOptionalInput(
        map['sbfmVerifiedBots'],
        pulumi.decodeString,
      ),
      suppressSessionScore: pulumi.decodeOptionalInput(
        map['suppressSessionScore'],
        pulumi.decodeBool,
      ),
    );
  }
}
