// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_billingbenefits_get_discount_args_doc}
/// Arguments for getDiscount.
/// {@endtemplate}
/// {@macro pulumi_billingbenefits_get_discount_args_doc}
class const GetDiscountArgs({
  /// Name of the discount
  required final pulumi.Input<String> discountName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discountName': discountName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discountName: pulumi.decodeInput(
        map['discountName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
