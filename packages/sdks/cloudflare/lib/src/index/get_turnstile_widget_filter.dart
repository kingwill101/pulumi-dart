// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTurnstileWidgetFilter({
  /// Direction to order widgets.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Filter widgets by field. The `name` field uses case-insensitive
  /// substring matching; `sitekey` uses exact matching.
  /// Format: `field:value`
  final pulumi.Input<String?>? filter,

  /// Field to order widgets by.
  /// Available values: "id", "sitekey", "name", "createdOn", "modifiedOn".
  final pulumi.Input<String?>? order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': ?direction,
      'filter': ?filter,
      'order': ?order,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
    );
  }
}
