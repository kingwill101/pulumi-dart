// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Import SQL Collector properties class.
class const ImportSqlCollectorPropertiesResponse({
  /// When was import SQL collector first created.
  required final pulumi.Input<String> createdTimestamp,

  /// The sql db extended details.
  final pulumi.Input<String?>? discoverySiteId,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// When was import SQL collector last updated.
  required final pulumi.Input<String> updatedTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdTimestamp': createdTimestamp,
      'discoverySiteId': ?discoverySiteId,
      'provisioningState': provisioningState,
      'updatedTimestamp': updatedTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdTimestamp: pulumi.decodeInput(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      discoverySiteId: pulumi.decodeOptionalInput(
        map['discoverySiteId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      updatedTimestamp: pulumi.decodeInput(
        map['updatedTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
