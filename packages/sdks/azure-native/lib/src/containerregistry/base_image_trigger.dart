// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The trigger based on base image dependency.
class BaseImageTrigger {
  /// The type of the auto trigger for base image dependency updates.
  final pulumi.Input<dynamic> baseImageTriggerType;

  /// The name of the trigger.
  final pulumi.Input<String> name;

  /// The current status of trigger.
  final pulumi.Input<dynamic>? status;

  /// The endpoint URL for receiving update triggers.
  final pulumi.Input<String?>? updateTriggerEndpoint;

  /// Type of Payload body for Base image update triggers.
  final pulumi.Input<dynamic>? updateTriggerPayloadType;

  /// Creates a new [BaseImageTrigger].
  /// [baseImageTriggerType] The type of the auto trigger for base image dependency updates.
  /// [name] The name of the trigger.
  /// [status] The current status of trigger.
  /// [updateTriggerEndpoint] The endpoint URL for receiving update triggers.
  /// [updateTriggerPayloadType] Type of Payload body for Base image update triggers.
  new({
    required this.baseImageTriggerType,
    required this.name,
    pulumi.Input<dynamic>? status,
    this.updateTriggerEndpoint,
    this.updateTriggerPayloadType,
  }) : status = status ?? pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseImageTriggerType': baseImageTriggerType,
      'name': name,
      'status': ?status,
      'updateTriggerEndpoint': ?updateTriggerEndpoint,
      'updateTriggerPayloadType': ?updateTriggerPayloadType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseImageTriggerType: pulumi.decodeInput(
        map['baseImageTriggerType'],
        (value) => value,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      updateTriggerEndpoint: pulumi.decodeOptionalInput(
        map['updateTriggerEndpoint'],
        pulumi.decodeString,
      ),
      updateTriggerPayloadType: pulumi.decodeOptionalInput(
        map['updateTriggerPayloadType'],
        (value) => value,
      ),
    );
  }
}
