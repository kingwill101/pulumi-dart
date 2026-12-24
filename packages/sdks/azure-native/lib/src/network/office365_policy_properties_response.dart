// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'break_out_category_policies_response.dart';

/// Network Virtual Appliance Sku Properties.
class const Office365PolicyPropertiesResponse({
  /// Office 365 breakout categories.
  final pulumi.Input<BreakOutCategoryPoliciesResponse?>? breakOutCategories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'breakOutCategories':
          ?pulumi.Input.mapOptionalInputValue<
            BreakOutCategoryPoliciesResponse,
            Map<String, dynamic>
          >(breakOutCategories, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      breakOutCategories: pulumi.decodeOptionalObjectInput(
        map['breakOutCategories'],
        BreakOutCategoryPoliciesResponse.fromMap,
      ),
    );
  }
}
