// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RunBookJobSchedule({
  /// The UUID of automation runbook job schedule ID.
  final pulumi.Input<String?>? jobScheduleId,

  /// A map of key/value pairs corresponding to the arguments that can be passed to the Runbook.
  ///
  /// &gt; **Note:** The parameter keys/names must strictly be in lowercase, even if this is not the case in the runbook. This is due to a limitation in Azure Automation where the parameter names are normalized. The values specified don't have this limitation.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Name of a Hybrid Worker Group the Runbook will be executed on.
  final pulumi.Input<String?>? runOn,

  /// The name of the Schedule.
  required final pulumi.Input<String> scheduleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobScheduleId': ?jobScheduleId,
      'parameters': ?parameters,
      'runOn': ?runOn,
      'scheduleName': scheduleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobScheduleId: pulumi.decodeOptionalInput(
        map['jobScheduleId'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      runOn: pulumi.decodeOptionalInput(map['runOn'], pulumi.decodeString),
      scheduleName: pulumi.decodeInput(
        map['scheduleName'],
        pulumi.decodeString,
      ),
    );
  }
}
