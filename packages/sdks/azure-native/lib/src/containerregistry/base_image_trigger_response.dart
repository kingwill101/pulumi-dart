// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The trigger based on base image dependency.
class BaseImageTriggerResponse {
  /// The type of the auto trigger for base image dependency updates.
  final pulumi.Input<String> baseImageTriggerType;

  /// The name of the trigger.
  final pulumi.Input<String> name;

  /// The current status of trigger.
  final pulumi.Input<String?>? status;

  /// The endpoint URL for receiving update triggers.
  final pulumi.Input<String?>? updateTriggerEndpoint;

  /// Type of Payload body for Base image update triggers.
  final pulumi.Input<String?>? updateTriggerPayloadType;

  /// Creates a new [BaseImageTriggerResponse].
  /// [baseImageTriggerType] The type of the auto trigger for base image dependency updates.
  /// [name] The name of the trigger.
  /// [status] The current status of trigger.
  /// [updateTriggerEndpoint] The endpoint URL for receiving update triggers.
  /// [updateTriggerPayloadType] Type of Payload body for Base image update triggers.
  new({
    required this.baseImageTriggerType,
    required this.name,
    pulumi.Input<String?>? status,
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
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      updateTriggerEndpoint: pulumi.decodeOptionalInput(
        map['updateTriggerEndpoint'],
        pulumi.decodeString,
      ),
      updateTriggerPayloadType: pulumi.decodeOptionalInput(
        map['updateTriggerPayloadType'],
        pulumi.decodeString,
      ),
    );
  }
}
