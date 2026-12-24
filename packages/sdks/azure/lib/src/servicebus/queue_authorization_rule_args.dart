// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicebus_queue_authorization_rule_queue_authorization_rule_args_doc}
/// The set of arguments for QueueAuthorizationRule.
/// {@endtemplate}
/// {@macro pulumi_servicebus_queue_authorization_rule_queue_authorization_rule_args_doc}
class const QueueAuthorizationRuleArgs({
  /// Does this Authorization Rule have Listen permissions to the ServiceBus Queue? Defaults to `false`.
  final pulumi.Input<bool?>? listen,

  /// Does this Authorization Rule have Manage permissions to the ServiceBus Queue? When this property is `true` - both `listen` and `send` must be too. Defaults to `false`.
  final pulumi.Input<bool?>? manage,

  /// Specifies the name of the Authorization Rule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the ID of the ServiceBus Queue. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** At least one of the 3 permissions below needs to be set.
  required final pulumi.Input<String> queueId,

  /// Does this Authorization Rule have Send permissions to the ServiceBus Queue? Defaults to `false`.
  final pulumi.Input<bool?>? send,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'listen': ?listen,
      'manage': ?manage,
      'name': ?name,
      'queueId': queueId,
      'send': ?send,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      listen: pulumi.decodeOptionalInput(map['listen'], pulumi.decodeBool),
      manage: pulumi.decodeOptionalInput(map['manage'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      queueId: pulumi.decodeInput(map['queueId'], pulumi.decodeString),
      send: pulumi.decodeOptionalInput(map['send'], pulumi.decodeBool),
    );
  }
}
