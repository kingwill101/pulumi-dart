// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegistryTaskBaseImageTrigger({
  /// Should the trigger be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The name which should be used for this trigger.
  required final pulumi.Input<String> name,

  /// The type of the trigger. Possible values are `All` and `Runtime`.
  required final pulumi.Input<String> type,

  /// The endpoint URL for receiving the trigger.
  final pulumi.Input<String?>? updateTriggerEndpoint,

  /// Type of payload body for the trigger. Possible values are `Default` and `Token`.
  final pulumi.Input<String?>? updateTriggerPayloadType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'name': name,
      'type': type,
      'updateTriggerEndpoint': ?updateTriggerEndpoint,
      'updateTriggerPayloadType': ?updateTriggerPayloadType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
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
