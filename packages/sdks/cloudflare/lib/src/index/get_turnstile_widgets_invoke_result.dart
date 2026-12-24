// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_turnstile_widgets_result.dart';

/// Result data returned by getTurnstileWidgets.
class const GetTurnstileWidgetsInvokeResult({
  /// Identifier
  final String? accountId,

  /// Direction to order widgets.
  /// Available values: "asc", "desc".
  final String? direction,

  /// Filter widgets by field. The `name` field uses case-insensitive
  /// substring matching; `sitekey` uses exact matching.
  /// Format: `field:value`
  final String? filter,
  final int? maxItems,
  final String? order,
  final List<GetTurnstileWidgetsResult>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'filter': ?filter,
      'maxItems': ?maxItems,
      'order': ?order,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTurnstileWidgetsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetTurnstileWidgetsResult.fromMap),
      ),
    );
  }
}
