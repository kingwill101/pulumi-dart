// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HubEventListener({
  /// Specifies the event hub name to receive the events.
  required final pulumi.Input<String> eventhubName,

  /// Specifies the event hub namespace name to receive the events.
  required final pulumi.Input<String> eventhubNamespaceName,

  /// Specifies the list of system events. Supported values are `connected` and `disconnected`.
  final pulumi.Input<List<String>?>? systemEventNameFilters,

  /// Specifies the list of matching user event names. `["*"]` can be used to match all events.
  final pulumi.Input<List<String>?>? userEventNameFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventhubName': eventhubName,
      'eventhubNamespaceName': eventhubNamespaceName,
      'systemEventNameFilters': ?systemEventNameFilters,
      'userEventNameFilters': ?userEventNameFilters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventhubName: pulumi.decodeInput(
        map['eventhubName'],
        pulumi.decodeString,
      ),
      eventhubNamespaceName: pulumi.decodeInput(
        map['eventhubNamespaceName'],
        pulumi.decodeString,
      ),
      systemEventNameFilters: pulumi.decodeOptionalInput(
        map['systemEventNameFilters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userEventNameFilters: pulumi.decodeOptionalInput(
        map['userEventNameFilters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
