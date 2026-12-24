// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ActivityLogAlertCriteriaServiceHealth({
  /// Events this alert will monitor Possible values are `Incident`, `Maintenance`, `Informational`, `ActionRequired` and `Security`.
  final pulumi.Input<List<String>?>? events,

  /// Locations this alert will monitor. For example, `West Europe`.
  final pulumi.Input<List<String>?>? locations,

  /// Services this alert will monitor. For example, `Activity Logs & Alerts`, `Action Groups`. Defaults to all Services.
  final pulumi.Input<List<String>?>? services,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'events': ?events,
      'locations': ?locations,
      'services': ?services,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      events: pulumi.decodeOptionalInput(
        map['events'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      services: pulumi.decodeOptionalInput(
        map['services'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
