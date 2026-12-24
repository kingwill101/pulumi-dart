// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'product_code_values_enum_value_response.dart';

/// Definition of ProductCode
class const ProductCodeResponse({
  /// &lt;p&gt;The product code.&lt;/p&gt;
  final pulumi.Input<String?>? productCodeId,

  /// &lt;p&gt;The type of product code.&lt;/p&gt;
  final pulumi.Input<ProductCodeValuesEnumValueResponse?>? productCodeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'productCodeId': ?productCodeId,
      'productCodeType':
          ?pulumi.Input.mapOptionalInputValue<
            ProductCodeValuesEnumValueResponse,
            Map<String, dynamic>
          >(productCodeType, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      productCodeId: pulumi.decodeOptionalInput(
        map['productCodeId'],
        pulumi.decodeString,
      ),
      productCodeType: pulumi.decodeOptionalObjectInput(
        map['productCodeType'],
        ProductCodeValuesEnumValueResponse.fromMap,
      ),
    );
  }
}
