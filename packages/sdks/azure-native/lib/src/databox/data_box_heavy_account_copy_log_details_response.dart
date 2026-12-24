// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Copy log details for a storage account for Databox heavy
class const DataBoxHeavyAccountCopyLogDetailsResponse({
  /// Account name.
  required final pulumi.Input<String> accountName,

  /// Indicates the type of job details.
  /// Expected value is 'DataBoxHeavy'.
  required final pulumi.Input<String> copyLogDetailsType,

  /// Link for copy logs.
  required final pulumi.Input<List<String>> copyLogLink,

  /// Link for copy verbose logs. This will be set only when the LogCollectionLevel is set to verbose.
  required final pulumi.Input<List<String>> copyVerboseLogLink,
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
      copyLogLink: pulumi.decodeInput(
        map['copyLogLink'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      copyVerboseLogLink: pulumi.decodeInput(
        map['copyVerboseLogLink'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
