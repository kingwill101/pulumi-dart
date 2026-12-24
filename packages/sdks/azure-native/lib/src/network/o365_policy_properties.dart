// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'o365_break_out_category_policies.dart';

/// The Office365 breakout policy.
class const O365PolicyProperties({
  /// Office365 breakout categories.
  final pulumi.Input<O365BreakOutCategoryPolicies?>? breakOutCategories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'breakOutCategories':
          ?pulumi.Input.mapOptionalInputValue<
            O365BreakOutCategoryPolicies,
            Map<String, dynamic>
          >(breakOutCategories, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      breakOutCategories: pulumi.decodeOptionalObjectInput(
        map['breakOutCategories'],
        O365BreakOutCategoryPolicies.fromMap,
      ),
    );
  }
}
