// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TriggerTrigger({
  /// The branches that will be included in the trigger configuration. If no branches   are specified, the trigger will apply to all branches.
  final pulumi.Input<List<String>?>? branches,

  /// Any custom data associated with the trigger that will be included in the information sent to the target of the trigger.
  final pulumi.Input<String?>? customData,

  /// The ARN of the resource that is the target for a trigger. For example, the ARN of a topic in Amazon Simple Notification Service (SNS).
  required final pulumi.Input<String> destinationArn,

  /// The repository events that will cause the trigger to run actions in another service, such as sending a notification through Amazon Simple Notification Service (SNS). If no events are specified, the trigger will run for all repository events. Event types include: `all`, `updateReference`, `createReference`, `deleteReference`.
  required final pulumi.Input<List<String>> events,

  /// The name of the trigger.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branches': ?branches,
      'customData': ?customData,
      'destinationArn': destinationArn,
      'events': events,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branches: pulumi.decodeOptionalInput(
        map['branches'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      customData: pulumi.decodeOptionalInput(
        map['customData'],
        pulumi.decodeString,
      ),
      destinationArn: pulumi.decodeInput(
        map['destinationArn'],
        pulumi.decodeString,
      ),
      events: pulumi.decodeInput(
        map['events'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
