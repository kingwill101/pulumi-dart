// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_details_response.dart';
import 'shipping_address_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAddress.
class const GetAddressResult({
  /// Type of address based on its usage context.
  final String? addressClassification,

  /// Status of address validation.
  final String? addressValidationStatus,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Contact details for the address.
  final ContactDetailsResponse? contactDetails,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Provisioning state
  final String? provisioningState,

  /// Shipping details for the address.
  final ShippingAddressResponse? shippingAddress,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressClassification': ?addressClassification,
      'addressValidationStatus': ?addressValidationStatus,
      'azureApiVersion': ?azureApiVersion,
      'contactDetails': ?contactDetails?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'shippingAddress': ?shippingAddress?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressClassification: pulumi.decodeOptional(
        map['addressClassification'],
        pulumi.decodeString,
      ),
      addressValidationStatus: pulumi.decodeOptional(
        map['addressValidationStatus'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      contactDetails: pulumi.decodeNullableObject(
        map['contactDetails'],
        ContactDetailsResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      shippingAddress: pulumi.decodeNullableObject(
        map['shippingAddress'],
        ShippingAddressResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
