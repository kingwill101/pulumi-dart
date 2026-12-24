// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_email_routing_rules_get_email_routing_rules_args_doc}
/// Arguments for getEmailRoutingRules.
/// {@endtemplate}
/// {@macro pulumi_index_get_email_routing_rules_get_email_routing_rules_args_doc}
class const GetEmailRoutingRulesArgs({
  /// Filter by enabled routing rules.
  final pulumi.Input<bool?>? enabled,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'maxItems': ?maxItems,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
