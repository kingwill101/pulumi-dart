// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_response_vmmigration_v1alpha1.dart';

/// UpgradeStatus contains information about upgradeAppliance operation.
class const UpgradeStatusResponseVmmigrationV1alpha1({
  /// Provides details on the state of the upgrade operation in case of an error.
  required final pulumi.Input<StatusResponseVmmigrationV1alpha1> error,

  /// The version from which we upgraded.
  required final pulumi.Input<String> previousVersion,

  /// The time the operation was started.
  required final pulumi.Input<String> startTime,

  /// The state of the upgradeAppliance operation.
  required final pulumi.Input<String> state,

  /// The version to upgrade to.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          pulumi.Input.mapInputValue<
            StatusResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'previousVersion': previousVersion,
      'startTime': startTime,
      'state': state,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeObjectInput(
        map['error'],
        StatusResponseVmmigrationV1alpha1.fromMap,
      ),
      previousVersion: pulumi.decodeInput(
        map['previousVersion'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
