import 'package:pulumi/pulumi.dart' as pulumi;

import 'discount_custom_price_multi_currency_response.dart';
import 'discount_custom_price_response.dart';
import 'discount_product_family_response.dart';
import 'discount_product_response.dart';
import 'discount_type_product_sku_response.dart';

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
  /// Typed view of [discountTypeProperties].
  pulumi.Output<EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnion?>?
  get discountTypePropertiesValue => switch (discountTypeProperties) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnion?
      >(
        input,
        (value) => value == null
            ? null
            : EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnion.fromValue(
                value,
              ),
      ),
  };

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

/// Typed variants selected by the 'discountType' wire property.
sealed class EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnion item => item,
    DiscountCustomPriceResponse item =>
      EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnionAsDiscountCustomPriceResponse(
        item,
      ),
    DiscountCustomPriceMultiCurrencyResponse item =>
      EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnionAsDiscountCustomPriceMultiCurrencyResponse(
        item,
      ),
    DiscountProductResponse item =>
      EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnionAsDiscountProductResponse(
        item,
      ),
    DiscountProductFamilyResponse item =>
      EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnionAsDiscountProductFamilyResponse(
        item,
      ),
    DiscountTypeProductSkuResponse item =>
      EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnionAsDiscountTypeProductSkuResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['discountType']) {
    'CustomPrice' =>
      EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnionAsDiscountCustomPriceResponse(
        DiscountCustomPriceResponse.fromMap(map),
      ),
    'CustomPriceMultiCurrency' =>
      EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnionAsDiscountCustomPriceMultiCurrencyResponse(
        DiscountCustomPriceMultiCurrencyResponse.fromMap(map),
      ),
    'Product' =>
      EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnionAsDiscountProductResponse(
        DiscountProductResponse.fromMap(map),
      ),
    'ProductFamily' =>
      EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnionAsDiscountProductFamilyResponse(
        DiscountProductFamilyResponse.fromMap(map),
      ),
    'Sku' =>
      EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnionAsDiscountTypeProductSkuResponse(
        DiscountTypeProductSkuResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnion discriminator',
    ),
  };
}

final class const EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnionAsDiscountCustomPriceResponse(
  final DiscountCustomPriceResponse value,
) extends EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discountType': 'CustomPrice',
    ...value.toMap(),
  };
}

final class const EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnionAsDiscountCustomPriceMultiCurrencyResponse(
  final DiscountCustomPriceMultiCurrencyResponse value,
) extends EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discountType': 'CustomPriceMultiCurrency',
    ...value.toMap(),
  };
}

final class const EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnionAsDiscountProductResponse(
  final DiscountProductResponse value,
) extends EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'discountType': 'Product', ...value.toMap()};
}

final class const EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnionAsDiscountProductFamilyResponse(
  final DiscountProductFamilyResponse value,
) extends EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discountType': 'ProductFamily',
    ...value.toMap(),
  };
}

final class const EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnionAsDiscountTypeProductSkuResponse(
  final DiscountTypeProductSkuResponse value,
) extends EntityTypePrimaryDiscountResponseDiscountTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'discountType': 'Sku', ...value.toMap()};
}
