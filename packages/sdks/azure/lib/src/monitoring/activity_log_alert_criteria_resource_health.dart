// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ActivityLogAlertCriteriaResourceHealth({
  /// The current resource health statuses that will log an alert. Possible values are `Available`, `Degraded`, `Unavailable` and `Unknown`.
  final pulumi.Input<List<String>?>? currents,

  /// The previous resource health statuses that will log an alert. Possible values are `Available`, `Degraded`, `Unavailable` and `Unknown`.
  final pulumi.Input<List<String>?>? previouses,

  /// The reason that will log an alert. Possible values are `PlatformInitiated` (such as a problem with the resource in an affected region of an Azure incident), `UserInitiated` (such as a shutdown request of a VM) and `Unknown`.
  final pulumi.Input<List<String>?>? reasons,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currents': ?currents,
      'previouses': ?previouses,
      'reasons': ?reasons,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currents: pulumi.decodeOptionalInput(
        map['currents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      previouses: pulumi.decodeOptionalInput(
        map['previouses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      reasons: pulumi.decodeOptionalInput(
        map['reasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
