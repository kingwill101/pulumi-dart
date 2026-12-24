// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Entity type for primary discounts
class const EntityTypePrimaryDiscount({
  /// List of applied scopes supported for discounts.
  final pulumi.Input<dynamic>? appliedScopeType,

  /// This defines the conditions for a given discount type.
  final pulumi.Input<dynamic>? discountTypeProperties,

  /// This defines a user friendly display name for the discount.
  final pulumi.Input<String?>? displayName,

  /// End date of the discount. No duration will be supported. Allowed value is any date greater than or equal to startDate.
  required final pulumi.Input<String> endAt,

  /// This defines whether the entity being created is primary or affiliate. Supported values: primary, affiliate. Validation: Required, must match one of the 2 values.
  /// Expected value is 'Primary'.
  required final pulumi.Input<String> entityType,

  /// This is the catalog UPN for the product.
  required final pulumi.Input<String> productCode,

  /// Start date of the discount. Value is the date the discount started or will start in the future.
  required final pulumi.Input<String> startAt,

  /// This is the globally unique identifier of the Discount which will not change for the lifetime of the Discount.
  final pulumi.Input<String?>? systemId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appliedScopeType': ?appliedScopeType,
      'discountTypeProperties': ?discountTypeProperties,
      'displayName': ?displayName,
      'endAt': endAt,
      'entityType': entityType,
      'productCode': productCode,
      'startAt': startAt,
      'systemId': ?systemId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appliedScopeType: pulumi.decodeOptionalInput(
        map['appliedScopeType'],
        (value) => value,
      ),
      discountTypeProperties: pulumi.decodeOptionalInput(
        map['discountTypeProperties'],
        (value) => value,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      endAt: pulumi.decodeInput(map['endAt'], pulumi.decodeString),
      entityType: pulumi.decodeInput(map['entityType'], pulumi.decodeString),
      productCode: pulumi.decodeInput(map['productCode'], pulumi.decodeString),
      startAt: pulumi.decodeInput(map['startAt'], pulumi.decodeString),
      systemId: pulumi.decodeOptionalInput(
        map['systemId'],
        pulumi.decodeString,
      ),
    );
  }
}
