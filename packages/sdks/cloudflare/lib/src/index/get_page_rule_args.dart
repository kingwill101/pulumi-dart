// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_page_rule_get_page_rule_args_doc}
/// Arguments for getPageRule.
/// {@endtemplate}
/// {@macro pulumi_index_get_page_rule_get_page_rule_args_doc}
class const GetPageRuleArgs({
  /// Identifier.
  required final pulumi.Input<String> pageruleId,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pageruleId': pageruleId, 'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pageruleId: pulumi.decodeInput(map['pageruleId'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
