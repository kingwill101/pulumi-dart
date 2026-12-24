import 'package:pulumi/pulumi.dart' as pulumi;

import 'discount_custom_price.dart';
import 'discount_custom_price_multi_currency.dart';
import 'discount_product.dart';
import 'discount_product_family.dart';
import 'discount_type_product_sku.dart';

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
  /// Typed view of [discountTypeProperties].
  pulumi.Output<EntityTypePrimaryDiscountDiscountTypePropertiesUnion?>?
  get discountTypePropertiesValue => switch (discountTypeProperties) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        EntityTypePrimaryDiscountDiscountTypePropertiesUnion?
      >(
        input,
        (value) => value == null
            ? null
            : EntityTypePrimaryDiscountDiscountTypePropertiesUnion.fromValue(
                value,
              ),
      ),
  };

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

/// Typed variants selected by the 'discountType' wire property.
sealed class EntityTypePrimaryDiscountDiscountTypePropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    EntityTypePrimaryDiscountDiscountTypePropertiesUnion item => item,
    DiscountCustomPrice item =>
      EntityTypePrimaryDiscountDiscountTypePropertiesUnionAsDiscountCustomPrice(
        item,
      ),
    DiscountCustomPriceMultiCurrency item =>
      EntityTypePrimaryDiscountDiscountTypePropertiesUnionAsDiscountCustomPriceMultiCurrency(
        item,
      ),
    DiscountProduct item =>
      EntityTypePrimaryDiscountDiscountTypePropertiesUnionAsDiscountProduct(
        item,
      ),
    DiscountProductFamily item =>
      EntityTypePrimaryDiscountDiscountTypePropertiesUnionAsDiscountProductFamily(
        item,
      ),
    DiscountTypeProductSku item =>
      EntityTypePrimaryDiscountDiscountTypePropertiesUnionAsDiscountTypeProductSku(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      EntityTypePrimaryDiscountDiscountTypePropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid EntityTypePrimaryDiscountDiscountTypePropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['discountType']) {
    'CustomPrice' =>
      EntityTypePrimaryDiscountDiscountTypePropertiesUnionAsDiscountCustomPrice(
        DiscountCustomPrice.fromMap(map),
      ),
    'CustomPriceMultiCurrency' =>
      EntityTypePrimaryDiscountDiscountTypePropertiesUnionAsDiscountCustomPriceMultiCurrency(
        DiscountCustomPriceMultiCurrency.fromMap(map),
      ),
    'Product' =>
      EntityTypePrimaryDiscountDiscountTypePropertiesUnionAsDiscountProduct(
        DiscountProduct.fromMap(map),
      ),
    'ProductFamily' =>
      EntityTypePrimaryDiscountDiscountTypePropertiesUnionAsDiscountProductFamily(
        DiscountProductFamily.fromMap(map),
      ),
    'Sku' =>
      EntityTypePrimaryDiscountDiscountTypePropertiesUnionAsDiscountTypeProductSku(
        DiscountTypeProductSku.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown EntityTypePrimaryDiscountDiscountTypePropertiesUnion discriminator',
    ),
  };
}

final class const EntityTypePrimaryDiscountDiscountTypePropertiesUnionAsDiscountCustomPrice(
  final DiscountCustomPrice value,
) extends EntityTypePrimaryDiscountDiscountTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discountType': 'CustomPrice',
    ...value.toMap(),
  };
}

final class const EntityTypePrimaryDiscountDiscountTypePropertiesUnionAsDiscountCustomPriceMultiCurrency(
  final DiscountCustomPriceMultiCurrency value,
) extends EntityTypePrimaryDiscountDiscountTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discountType': 'CustomPriceMultiCurrency',
    ...value.toMap(),
  };
}

final class const EntityTypePrimaryDiscountDiscountTypePropertiesUnionAsDiscountProduct(
  final DiscountProduct value,
) extends EntityTypePrimaryDiscountDiscountTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'discountType': 'Product', ...value.toMap()};
}

final class const EntityTypePrimaryDiscountDiscountTypePropertiesUnionAsDiscountProductFamily(
  final DiscountProductFamily value,
) extends EntityTypePrimaryDiscountDiscountTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discountType': 'ProductFamily',
    ...value.toMap(),
  };
}

final class const EntityTypePrimaryDiscountDiscountTypePropertiesUnionAsDiscountTypeProductSku(
  final DiscountTypeProductSku value,
) extends EntityTypePrimaryDiscountDiscountTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'discountType': 'Sku', ...value.toMap()};
}
