// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listPaloAltoNetworksCloudngfwOperationProductSerialNumberStatus.
class const ListPaloAltoNetworksCloudngfwOperationProductSerialNumberStatusResult({
  /// product Serial associated with given resource
  final String? serialNumber,

  /// allocation status of the product serial number
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serialNumber': ?serialNumber, 'status': ?status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serialNumber: pulumi.decodeOptional(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
