// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'additional_customer_properties_response.dart';
import 'customer_entity_response.dart';
import 'error_detail_response.dart';

/// Model representing customer for connectedCache resource
class const CustomerPropertyResponse({
  /// Mcc customer resource additional properties.
  final pulumi.Input<AdditionalCustomerPropertiesResponse?>?
  additionalCustomerProperties,

  /// Mcc customer resource (customer entity).
  final pulumi.Input<CustomerEntityResponse?>? customer,

  /// Mcc response error details.
  required final pulumi.Input<ErrorDetailResponse> error,

  /// The provisioned state of the resource
  required final pulumi.Input<String> provisioningState,

  /// HTTP error status code.
  required final pulumi.Input<String> status,

  /// Mcc response status code.
  required final pulumi.Input<String> statusCode,

  /// Mcc response status details for retrieving response inner details.
  required final pulumi.Input<String> statusDetails,

  /// Mcc response status text as string for retrieving status details.
  required final pulumi.Input<String> statusText,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalCustomerProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AdditionalCustomerPropertiesResponse,
            Map<String, dynamic>
          >(additionalCustomerProperties, (value) => value.toMap()),
      'customer':
          ?pulumi.Input.mapOptionalInputValue<
            CustomerEntityResponse,
            Map<String, dynamic>
          >(customer, (value) => value.toMap()),
      'error':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            error,
            (value) => value.toMap(),
          ),
      'provisioningState': provisioningState,
      'status': status,
      'statusCode': statusCode,
      'statusDetails': statusDetails,
      'statusText': statusText,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalCustomerProperties: pulumi.decodeOptionalObjectInput(
        map['additionalCustomerProperties'],
        AdditionalCustomerPropertiesResponse.fromMap,
      ),
      customer: pulumi.decodeOptionalObjectInput(
        map['customer'],
        CustomerEntityResponse.fromMap,
      ),
      error: pulumi.decodeObjectInput(
        map['error'],
        ErrorDetailResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusCode: pulumi.decodeInput(map['statusCode'], pulumi.decodeString),
      statusDetails: pulumi.decodeInput(
        map['statusDetails'],
        pulumi.decodeString,
      ),
      statusText: pulumi.decodeInput(map['statusText'], pulumi.decodeString),
    );
  }
}
