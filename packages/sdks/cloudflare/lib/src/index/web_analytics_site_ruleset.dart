// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAnalyticsSiteRuleset({
  /// Whether the ruleset is enabled.
  final pulumi.Input<bool?>? enabled,

  /// The Web Analytics ruleset identifier.
  final pulumi.Input<String?>? id,
  final pulumi.Input<String?>? zoneName,

  /// The zone identifier.
  final pulumi.Input<String?>? zoneTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'id': ?id,
      'zoneName': ?zoneName,
      'zoneTag': ?zoneTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      zoneName: pulumi.decodeOptionalInput(
        map['zoneName'],
        pulumi.decodeString,
      ),
      zoneTag: pulumi.decodeOptionalInput(map['zoneTag'], pulumi.decodeString),
    );
  }
}
