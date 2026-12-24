// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_subscription_details.dart';
import 'filterable_property.dart';

/// {@template pulumi_edgeorder_list_products_and_configuration_product_families_args_doc}
/// Arguments for listProductsAndConfigurationProductFamilies.
/// {@endtemplate}
/// {@macro pulumi_edgeorder_list_products_and_configuration_product_families_args_doc}
class const ListProductsAndConfigurationProductFamiliesArgs({
  /// Customer subscription properties. Clients can display available products to unregistered customers by explicitly passing subscription details.
  final pulumi.Input<CustomerSubscriptionDetails?>? customerSubscriptionDetails,

  /// $expand is supported on configurations parameter for product, which provides details on the configurations for the product.
  final pulumi.Input<String?>? expand,

  /// Dictionary of filterable properties on product family.
  required final pulumi.Input<Map<String, List<FilterableProperty>>>
  filterableProperties,

  /// $skipToken is supported on list of product families, which provides the next page in the list of product families.
  final pulumi.Input<String?>? skipToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerSubscriptionDetails':
          ?pulumi.Input.mapOptionalInputValue<
            CustomerSubscriptionDetails,
            Map<String, dynamic>
          >(customerSubscriptionDetails, (value) => value.toMap()),
      'expand': ?expand,
      'filterableProperties':
          pulumi.Input.mapInputValue<
            Map<String, List<FilterableProperty>>,
            Map<String, List<Map<String, dynamic>>>
          >(
            filterableProperties,
            (value) =>
                pulumi.Input.encodeMapValues<
                  List<FilterableProperty>,
                  List<Map<String, dynamic>>
                >(
                  value,
                  (value) =>
                      pulumi.Input.encodeList<
                        FilterableProperty,
                        Map<String, dynamic>
                      >(value, (value) => value.toMap()),
                ),
          ),
      'skipToken': ?skipToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerSubscriptionDetails: pulumi.decodeOptionalObjectInput(
        map['customerSubscriptionDetails'],
        CustomerSubscriptionDetails.fromMap,
      ),
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      filterableProperties: pulumi.decodeInput(
        map['filterableProperties'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeObjectList(value, FilterableProperty.fromMap),
        ),
      ),
      skipToken: pulumi.decodeOptionalInput(
        map['skipToken'],
        pulumi.decodeString,
      ),
    );
  }
}
