// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsVirtualMachineSourceImageReference({
  /// Specifies the offer of the image used to create the virtual machines. Changing this forces a new resource to be created.
  required final pulumi.Input<String> offer,

  /// Specifies the publisher of the image used to create the virtual machines. Changing this forces a new resource to be created.
  required final pulumi.Input<String> publisher,

  /// Specifies the SKU of the image used to create the virtual machines. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sku,

  /// Specifies the version of the image used to create the virtual machines. Changing this forces a new resource to be created.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'offer': offer,
      'publisher': publisher,
      'sku': sku,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      offer: pulumi.decodeInput(map['offer'], pulumi.decodeString),
      publisher: pulumi.decodeInput(map['publisher'], pulumi.decodeString),
      sku: pulumi.decodeInput(map['sku'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
