// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_monetization_rules_get_monetization_rules_args_doc}
/// Arguments for getMonetizationRules.
/// {@endtemplate}
/// {@macro pulumi_index_get_monetization_rules_get_monetization_rules_args_doc}
class const GetMonetizationRulesArgs({
  /// The unique ID of the zone.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString));
  }
}
