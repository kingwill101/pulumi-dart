// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'o365_break_out_category_policies_response.dart';

/// The Office365 breakout policy.
class const O365PolicyPropertiesResponse({
  /// Office365 breakout categories.
  final pulumi.Input<O365BreakOutCategoryPoliciesResponse?>? breakOutCategories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'breakOutCategories':
          ?pulumi.Input.mapOptionalInputValue<
            O365BreakOutCategoryPoliciesResponse,
            Map<String, dynamic>
          >(breakOutCategories, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      breakOutCategories: pulumi.decodeOptionalObjectInput(
        map['breakOutCategories'],
        O365BreakOutCategoryPoliciesResponse.fromMap,
      ),
    );
  }
}
