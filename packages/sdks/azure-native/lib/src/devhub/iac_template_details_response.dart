// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IacTemplateDetailsResponse({
  /// Count of the product
  final pulumi.Input<int?>? count,

  /// Naming convention of this product
  final pulumi.Input<String?>? namingConvention,

  /// The name of the products.
  final pulumi.Input<String?>? productName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'namingConvention': ?namingConvention,
      'productName': ?productName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      namingConvention: pulumi.decodeOptionalInput(
        map['namingConvention'],
        pulumi.decodeString,
      ),
      productName: pulumi.decodeOptionalInput(
        map['productName'],
        pulumi.decodeString,
      ),
    );
  }
}
