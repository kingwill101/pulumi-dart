// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_product_filter.dart';

/// {@template pulumi_pricing_get_product_get_product_args_doc}
/// Arguments for getProduct.
/// {@endtemplate}
/// {@macro pulumi_pricing_get_product_get_product_args_doc}
class const GetProductArgs({
  /// List of filters. Passed directly to the API (see GetProducts API reference). These filters must describe a single product, this resource will fail if more than one product is returned by the API.
  required final pulumi.Input<List<GetProductFilter>> filters,

  /// Code of the service. Available service codes can be fetched using the DescribeServices pricing API call.
  required final pulumi.Input<String> serviceCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          pulumi.Input.mapInputValue<
            List<GetProductFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<GetProductFilter, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'serviceCode': serviceCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetProductFilter.fromMap),
      ),
      serviceCode: pulumi.decodeInput(map['serviceCode'], pulumi.decodeString),
    );
  }
}
