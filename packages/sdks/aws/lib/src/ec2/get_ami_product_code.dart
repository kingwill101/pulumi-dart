// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAmiProductCode({
  /// The product code.
  required final pulumi.Input<String> productCodeId,

  /// The type of product code.
  required final pulumi.Input<String> productCodeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'productCodeId': productCodeId,
      'productCodeType': productCodeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      productCodeId: pulumi.decodeInput(
        map['productCodeId'],
        pulumi.decodeString,
      ),
      productCodeType: pulumi.decodeInput(
        map['productCodeType'],
        pulumi.decodeString,
      ),
    );
  }
}
