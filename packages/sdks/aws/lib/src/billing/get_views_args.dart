// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_billing_get_views_get_views_args_doc}
/// Arguments for getViews.
/// {@endtemplate}
/// {@macro pulumi_billing_get_views_get_views_args_doc}
class const GetViewsArgs({
  /// List of billing view types to retrieve. Valid values are `PRIMARY`, `BILLING_GROUP`, `CUSTOM`.
  final pulumi.Input<List<String>?>? billingViewTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'billingViewTypes': ?billingViewTypes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingViewTypes: pulumi.decodeOptionalInput(
        map['billingViewTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
