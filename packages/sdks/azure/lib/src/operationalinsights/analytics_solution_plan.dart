// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnalyticsSolutionPlan({
  final pulumi.Input<String?>? name,

  /// The product name of the solution. For example `OMSGallery/Containers`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> product,

  /// A promotion code to be used with the solution. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? promotionCode,

  /// The publisher of the solution. For example `Microsoft`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> publisher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'product': product,
      'promotionCode': ?promotionCode,
      'publisher': publisher,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      product: pulumi.decodeInput(map['product'], pulumi.decodeString),
      promotionCode: pulumi.decodeOptionalInput(
        map['promotionCode'],
        pulumi.decodeString,
      ),
      publisher: pulumi.decodeInput(map['publisher'], pulumi.decodeString),
    );
  }
}
