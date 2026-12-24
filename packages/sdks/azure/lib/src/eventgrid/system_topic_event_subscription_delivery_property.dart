// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SystemTopicEventSubscriptionDeliveryProperty({
  /// The name of the header to send on to the destination.
  required final pulumi.Input<String> headerName,

  /// Set to `true` if the `value` is a secret and should be protected, otherwise `false`. If `true` then this value won't be returned from Azure API calls.
  final pulumi.Input<bool?>? secret,

  /// If the `type` is `Dynamic`, then provide the payload field to be used as the value. Valid source fields differ by subscription type.
  final pulumi.Input<String?>? sourceField,

  /// Either `Static` or `Dynamic`.
  required final pulumi.Input<String> type,

  /// If the `type` is `Static`, then provide the value to use.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerName': headerName,
      'secret': ?secret,
      'sourceField': ?sourceField,
      'type': type,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headerName: pulumi.decodeInput(map['headerName'], pulumi.decodeString),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeBool),
      sourceField: pulumi.decodeOptionalInput(
        map['sourceField'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
