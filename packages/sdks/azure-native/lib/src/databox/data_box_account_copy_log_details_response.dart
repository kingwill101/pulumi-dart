// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Copy log details for a storage account of a DataBox job
class const DataBoxAccountCopyLogDetailsResponse({
  /// Account name.
  required final pulumi.Input<String> accountName,

  /// Indicates the type of job details.
  /// Expected value is 'DataBox'.
  required final pulumi.Input<String> copyLogDetailsType,

  /// Link for copy logs.
  required final pulumi.Input<String> copyLogLink,

  /// Link for copy verbose logs. This will be set only when LogCollectionLevel is set to Verbose.
  required final pulumi.Input<String> copyVerboseLogLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'copyLogDetailsType': copyLogDetailsType,
      'copyLogLink': copyLogLink,
      'copyVerboseLogLink': copyVerboseLogLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      copyLogDetailsType: pulumi.decodeInput(
        map['copyLogDetailsType'],
        pulumi.decodeString,
      ),
      copyLogLink: pulumi.decodeInput(map['copyLogLink'], pulumi.decodeString),
      copyVerboseLogLink: pulumi.decodeInput(
        map['copyVerboseLogLink'],
        pulumi.decodeString,
      ),
    );
  }
}
