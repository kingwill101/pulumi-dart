// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWebAnalyticsSitesResultRuleset({
  /// Whether the ruleset is enabled.
  required final pulumi.Input<bool> enabled,

  /// The Web Analytics ruleset identifier.
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> zoneName,

  /// The zone identifier.
  required final pulumi.Input<String> zoneTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'id': id,
      'zoneName': zoneName,
      'zoneTag': zoneTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      zoneName: pulumi.decodeInput(map['zoneName'], pulumi.decodeString),
      zoneTag: pulumi.decodeInput(map['zoneTag'], pulumi.decodeString),
    );
  }
}
