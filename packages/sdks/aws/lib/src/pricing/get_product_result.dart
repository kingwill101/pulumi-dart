// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_product_filter.dart';

/// Result data returned by getProduct.
class const GetProductResult({
  final List<GetProductFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Set to the product returned from the API.
  final String? result,
  final String? serviceCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetProductFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'result': ?result,
      'serviceCode': ?serviceCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetProductFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      result: pulumi.decodeOptional(map['result'], pulumi.decodeString),
      serviceCode: pulumi.decodeOptional(
        map['serviceCode'],
        pulumi.decodeString,
      ),
    );
  }
}
