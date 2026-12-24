// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The billing information of the resource.
class const ResourceSkuResponse({
  /// Optional, integer. The unit count of the resource.
  /// 1 for Free_F1/Standard_S1/Premium_P1, 100 for Premium_P2 by default.
  ///
  /// If present, following values are allowed:
  /// Free_F1: 1;
  /// Standard_S1: 1,2,3,4,5,6,7,8,9,10,20,30,40,50,60,70,80,90,100;
  /// Premium_P1:  1,2,3,4,5,6,7,8,9,10,20,30,40,50,60,70,80,90,100;
  /// Premium_P2:  100,200,300,400,500,600,700,800,900,1000;
  final pulumi.Input<int?>? capacity,

  /// Not used. Retained for future use.
  required final pulumi.Input<String> family,

  /// The name of the SKU. Required.
  ///
  /// Allowed values: Standard_S1, Free_F1, Premium_P1, Premium_P2
  required final pulumi.Input<String> name,

  /// Not used. Retained for future use.
  required final pulumi.Input<String> size,

  /// Optional tier of this particular SKU. 'Standard' or 'Free'.
  ///
  /// `Basic` is deprecated, use `Standard` instead.
  final pulumi.Input<String?>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': ?capacity,
      'family': family,
      'name': name,
      'size': size,
      'tier': ?tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      family: pulumi.decodeInput(map['family'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      size: pulumi.decodeInput(map['size'], pulumi.decodeString),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
    );
  }
}
