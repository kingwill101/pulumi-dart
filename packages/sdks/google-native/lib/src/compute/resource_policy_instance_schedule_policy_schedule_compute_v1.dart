// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Schedule for an instance operation.
class const ResourcePolicyInstanceSchedulePolicyScheduleComputeV1({
  /// Specifies the frequency for the operation, using the unix-cron format.
  final pulumi.Input<String?>? schedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'schedule': ?schedule};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schedule: pulumi.decodeOptionalInput(
        map['schedule'],
        pulumi.decodeString,
      ),
    );
  }
}
