// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DbSystemPropertiesDbHomeDatabasePropertiesDatabaseManagementConfig({
  /// (Output)
  /// The status of the Database Management service.
  /// Possible values:
  /// ENABLING
  /// ENABLED
  /// DISABLING
  /// DISABLED
  /// UPDATING
  /// FAILED_ENABLING
  /// FAILED_DISABLING
  /// FAILED_UPDATING
  final pulumi.Input<String?>? managementState,

  /// (Output)
  /// The Database Management type.
  /// Possible values:
  /// BASIC
  /// ADVANCED
  final pulumi.Input<String?>? managementType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementState': ?managementState,
      'managementType': ?managementType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementState: pulumi.decodeOptionalInput(
        map['managementState'],
        pulumi.decodeString,
      ),
      managementType: pulumi.decodeOptionalInput(
        map['managementType'],
        pulumi.decodeString,
      ),
    );
  }
}
