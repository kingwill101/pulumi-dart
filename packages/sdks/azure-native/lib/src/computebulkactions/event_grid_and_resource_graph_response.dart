// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies eventGridAndResourceGraph related Scheduled Event related configurations.
class const EventGridAndResourceGraphResponse({
  /// Specifies if event grid and resource graph is enabled for Scheduled event related configurations.
  final pulumi.Input<bool?>? enable,

  /// Specifies the api-version to determine which Scheduled Events configuration schema version will be delivered.
  final pulumi.Input<String?>? scheduledEventsApiVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enable': ?enable,
      'scheduledEventsApiVersion': ?scheduledEventsApiVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeBool),
      scheduledEventsApiVersion: pulumi.decodeOptionalInput(
        map['scheduledEventsApiVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
