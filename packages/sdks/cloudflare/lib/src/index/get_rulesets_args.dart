// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_rulesets_get_rulesets_args_doc}
/// Arguments for getRulesets.
/// {@endtemplate}
/// {@macro pulumi_index_get_rulesets_get_rulesets_args_doc}
class const GetRulesetsArgs({
  /// The unique ID of the account.
  final pulumi.Input<String?>? accountId,

  /// Maximum number of rulesets to fetch (defaults to 1000).
  final pulumi.Input<int?>? maxItems,

  /// The unique ID of the zone.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
