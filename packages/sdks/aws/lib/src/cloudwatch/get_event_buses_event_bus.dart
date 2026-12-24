// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEventBusesEventBus({
  /// The ARN of the event bus.
  required final pulumi.Input<String> arn,

  /// The time the event bus was created.
  required final pulumi.Input<String> creationTime,

  /// The event bus description.
  required final pulumi.Input<String> description,

  /// The time the event bus was last modified.
  required final pulumi.Input<String> lastModifiedTime,

  /// The name of the event bus.
  required final pulumi.Input<String> name,

  /// The permissions policy of the event bus, describing which other AWS accounts can write events to this event bus.
  required final pulumi.Input<String> policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'creationTime': creationTime,
      'description': description,
      'lastModifiedTime': lastModifiedTime,
      'name': name,
      'policy': policy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      creationTime: pulumi.decodeInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      lastModifiedTime: pulumi.decodeInput(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      policy: pulumi.decodeInput(map['policy'], pulumi.decodeString),
    );
  }
}
