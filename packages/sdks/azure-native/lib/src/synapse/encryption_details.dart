// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_managed_key_details.dart';

/// Details of the encryption associated with the workspace
class const EncryptionDetails({
  /// Customer Managed Key Details
  final pulumi.Input<CustomerManagedKeyDetails?>? cmk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cmk':
          ?pulumi.Input.mapOptionalInputValue<
            CustomerManagedKeyDetails,
            Map<String, dynamic>
          >(cmk, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cmk: pulumi.decodeOptionalObjectInput(
        map['cmk'],
        CustomerManagedKeyDetails.fromMap,
      ),
    );
  }
}
