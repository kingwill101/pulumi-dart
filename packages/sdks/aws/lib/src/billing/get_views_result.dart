// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_views_billing_view.dart';

/// Result data returned by getViews.
class const GetViewsResult({
  final List<String>? billingViewTypes,

  /// List of billing view objects with the following attributes:
  final List<GetViewsBillingView>? billingViews,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingViewTypes': ?billingViewTypes,
      'billingViews': ?switch (billingViews) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetViewsBillingView, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingViewTypes: pulumi.decodeOptional(
        map['billingViewTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      billingViews: pulumi.decodeOptional(
        map['billingViews'],
        (value) => pulumi.decodeObjectList(value, GetViewsBillingView.fromMap),
      ),
    );
  }
}
