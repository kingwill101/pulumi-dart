// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_managed_key_details_response.dart';

/// Details of the encryption associated with the workspace
class const EncryptionDetailsResponse({
  /// Customer Managed Key Details
  final pulumi.Input<CustomerManagedKeyDetailsResponse?>? cmk,

  /// Double Encryption enabled
  required final pulumi.Input<bool> doubleEncryptionEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cmk':
          ?pulumi.Input.mapOptionalInputValue<
            CustomerManagedKeyDetailsResponse,
            Map<String, dynamic>
          >(cmk, (value) => value.toMap()),
      'doubleEncryptionEnabled': doubleEncryptionEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cmk: pulumi.decodeOptionalObjectInput(
        map['cmk'],
        CustomerManagedKeyDetailsResponse.fromMap,
      ),
      doubleEncryptionEnabled: pulumi.decodeInput(
        map['doubleEncryptionEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
