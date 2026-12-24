// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Granular Copy Log Details for customer disk
class const DataBoxDiskGranularCopyLogDetailsResponse({
  /// Account id.
  required final pulumi.Input<String> accountId,

  /// Indicates the type of job details.
  /// Expected value is 'DataBoxCustomerDisk'.
  required final pulumi.Input<String> copyLogDetailsType,

  /// Link for copy error logs.
  required final pulumi.Input<String> errorLogLink,

  /// Disk Serial Number.
  required final pulumi.Input<String> serialNumber,

  /// Link for copy verbose logs.
  required final pulumi.Input<String> verboseLogLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'copyLogDetailsType': copyLogDetailsType,
      'errorLogLink': errorLogLink,
      'serialNumber': serialNumber,
      'verboseLogLink': verboseLogLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      copyLogDetailsType: pulumi.decodeInput(
        map['copyLogDetailsType'],
        pulumi.decodeString,
      ),
      errorLogLink: pulumi.decodeInput(
        map['errorLogLink'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      verboseLogLink: pulumi.decodeInput(
        map['verboseLogLink'],
        pulumi.decodeString,
      ),
    );
  }
}
