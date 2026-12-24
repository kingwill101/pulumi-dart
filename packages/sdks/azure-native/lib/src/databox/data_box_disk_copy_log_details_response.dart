// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Copy Log Details for a disk
class const DataBoxDiskCopyLogDetailsResponse({
  /// Indicates the type of job details.
  /// Expected value is 'DataBoxDisk'.
  required final pulumi.Input<String> copyLogDetailsType,

  /// Disk Serial Number.
  required final pulumi.Input<String> diskSerialNumber,

  /// Link for copy error logs.
  required final pulumi.Input<String> errorLogLink,

  /// Link for copy verbose logs.
  required final pulumi.Input<String> verboseLogLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copyLogDetailsType': copyLogDetailsType,
      'diskSerialNumber': diskSerialNumber,
      'errorLogLink': errorLogLink,
      'verboseLogLink': verboseLogLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copyLogDetailsType: pulumi.decodeInput(
        map['copyLogDetailsType'],
        pulumi.decodeString,
      ),
      diskSerialNumber: pulumi.decodeInput(
        map['diskSerialNumber'],
        pulumi.decodeString,
      ),
      errorLogLink: pulumi.decodeInput(
        map['errorLogLink'],
        pulumi.decodeString,
      ),
      verboseLogLink: pulumi.decodeInput(
        map['verboseLogLink'],
        pulumi.decodeString,
      ),
    );
  }
}
