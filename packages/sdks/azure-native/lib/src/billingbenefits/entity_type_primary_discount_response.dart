// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Entity type for primary discounts
class const EntityTypePrimaryDiscountResponse({
  /// List of applied scopes supported for discounts.
  final pulumi.Input<String?>? appliedScopeType,

  /// Fully-qualified identifier of the benefit under applicable benefit list.
  required final pulumi.Input<String> benefitResourceId,

  /// Billing account resource id where the discount metadata is present.
  required final pulumi.Input<String> billingAccountResourceId,

  /// Billing profile resource id where the discount is scoped to.
  required final pulumi.Input<String> billingProfileResourceId,

  /// Customer resource id where the discount is scoped to.
  required final pulumi.Input<String> customerResourceId,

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

  /// The state of the resource. Supported values are Pending, Failed, Succeeded, Canceled.
  required final pulumi.Input<String> provisioningState,

  /// Start date of the discount. Value is the date the discount started or will start in the future.
  required final pulumi.Input<String> startAt,

  /// Represents the current status of the discount.
  required final pulumi.Input<String> status,

  /// This is the globally unique identifier of the Discount which will not change for the lifetime of the Discount.
  final pulumi.Input<String?>? systemId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appliedScopeType': ?appliedScopeType,
      'benefitResourceId': benefitResourceId,
      'billingAccountResourceId': billingAccountResourceId,
      'billingProfileResourceId': billingProfileResourceId,
      'customerResourceId': customerResourceId,
      'discountTypeProperties': ?discountTypeProperties,
      'displayName': ?displayName,
      'endAt': endAt,
      'entityType': entityType,
      'productCode': productCode,
      'provisioningState': provisioningState,
      'startAt': startAt,
      'status': status,
      'systemId': ?systemId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appliedScopeType: pulumi.decodeOptionalInput(
        map['appliedScopeType'],
        pulumi.decodeString,
      ),
      benefitResourceId: pulumi.decodeInput(
        map['benefitResourceId'],
        pulumi.decodeString,
      ),
      billingAccountResourceId: pulumi.decodeInput(
        map['billingAccountResourceId'],
        pulumi.decodeString,
      ),
      billingProfileResourceId: pulumi.decodeInput(
        map['billingProfileResourceId'],
        pulumi.decodeString,
      ),
      customerResourceId: pulumi.decodeInput(
        map['customerResourceId'],
        pulumi.decodeString,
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
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      startAt: pulumi.decodeInput(map['startAt'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      systemId: pulumi.decodeOptionalInput(
        map['systemId'],
        pulumi.decodeString,
      ),
    );
  }
}
