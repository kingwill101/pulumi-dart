// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about migration eligibility of a server object
class const MigrationEligibilityInfoResponse({
  /// Whether object is eligible for migration or not.
  required final pulumi.Input<bool> isEligibleForMigration,

  /// Information about eligibility failure for the server object.
  required final pulumi.Input<List<String>> validationMessages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isEligibleForMigration': isEligibleForMigration,
      'validationMessages': validationMessages,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isEligibleForMigration: pulumi.decodeInput(
        map['isEligibleForMigration'],
        pulumi.decodeBool,
      ),
      validationMessages: pulumi.decodeInput(
        map['validationMessages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
