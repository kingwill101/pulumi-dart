// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for fleetspace Account in the fleetspace.
class const FleetspaceAccountPropertiesResponseGlobalDatabaseAccountProperties({
  /// The location of  global database account in the Fleetspace Account.
  final pulumi.Input<String?>? armLocation,

  /// The resource identifier of global database account in the Fleetspace Account.
  final pulumi.Input<String?>? resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'armLocation': ?armLocation,
      'resourceId': ?resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      armLocation: pulumi.decodeOptionalInput(
        map['armLocation'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
