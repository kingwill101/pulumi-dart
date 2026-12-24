// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// InstanceMigrationEligibility represents the feasibility information of a migration from UmN to WbI.
class const InstanceMigrationEligibilityResponse({
  /// Certain configurations make the UmN ineligible for an automatic migration. A manual migration is required.
  required final pulumi.Input<List<String>> errors,

  /// Certain configurations will be defaulted during the migration.
  required final pulumi.Input<List<String>> warnings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'errors': errors, 'warnings': warnings};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errors: pulumi.decodeInput(
        map['errors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      warnings: pulumi.decodeInput(
        map['warnings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
