// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'additional_customer_properties.dart';
import 'customer_entity.dart';

/// Model representing customer for connectedCache resource
class const CustomerProperty({
  /// Mcc customer resource additional properties.
  final pulumi.Input<AdditionalCustomerProperties?>?
  additionalCustomerProperties,

  /// Mcc customer resource (customer entity).
  final pulumi.Input<CustomerEntity?>? customer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalCustomerProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AdditionalCustomerProperties,
            Map<String, dynamic>
          >(additionalCustomerProperties, (value) => value.toMap()),
      'customer':
          ?pulumi.Input.mapOptionalInputValue<
            CustomerEntity,
            Map<String, dynamic>
          >(customer, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalCustomerProperties: pulumi.decodeOptionalObjectInput(
        map['additionalCustomerProperties'],
        AdditionalCustomerProperties.fromMap,
      ),
      customer: pulumi.decodeOptionalObjectInput(
        map['customer'],
        CustomerEntity.fromMap,
      ),
    );
  }
}
