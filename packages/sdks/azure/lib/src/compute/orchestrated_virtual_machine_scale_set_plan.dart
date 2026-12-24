// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OrchestratedVirtualMachineScaleSetPlan({
  /// Specifies the name of the image from the marketplace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> name,

  /// Specifies the product of the image from the marketplace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> product,

  /// Specifies the publisher of the image. Changing this forces a new resource to be created.
  required final pulumi.Input<String> publisher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'product': product,
      'publisher': publisher,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      product: pulumi.decodeInput(map['product'], pulumi.decodeString),
      publisher: pulumi.decodeInput(map['publisher'], pulumi.decodeString),
    );
  }
}
