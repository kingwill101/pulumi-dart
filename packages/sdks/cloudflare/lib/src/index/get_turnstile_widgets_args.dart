// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_turnstile_widgets_get_turnstile_widgets_args_doc}
/// Arguments for getTurnstileWidgets.
/// {@endtemplate}
/// {@macro pulumi_index_get_turnstile_widgets_get_turnstile_widgets_args_doc}
class const GetTurnstileWidgetsArgs({
  /// Identifier
  final pulumi.Input<String?>? accountId,

  /// Direction to order widgets.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Filter widgets by field. The `name` field uses case-insensitive
  /// substring matching; `sitekey` uses exact matching.
  /// Format: `field:value`
  final pulumi.Input<String?>? filter,
  final pulumi.Input<int?>? maxItems,
  final pulumi.Input<String?>? order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'filter': ?filter,
      'maxItems': ?maxItems,
      'order': ?order,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
    );
  }
}
