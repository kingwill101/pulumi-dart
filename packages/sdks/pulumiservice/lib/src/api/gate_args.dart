// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_gate_args_doc}
/// The set of arguments for Gate.
/// {@endtemplate}
/// {@macro pulumi_api_gate_args_doc}
class const GateArgs({
  /// Whether the change gate is enabled
  required final pulumi.Input<bool> enabled,

  /// The change gate identifier
  final pulumi.Input<String?>? gateID,

  /// Name of the change gate
  required final pulumi.Input<String> name,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// Rule configuration for the gate
  required final pulumi.Input<dynamic> rule,

  /// Target configuration for the gate
  required final pulumi.Input<dynamic> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'gateID': ?gateID,
      'name': name,
      'orgName': orgName,
      'rule': rule,
      'target': target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      gateID: pulumi.decodeOptionalInput(map['gateID'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      rule: pulumi.decodeInput(map['rule'], (value) => value),
      target: pulumi.decodeInput(map['target'], (value) => value),
    );
  }
}
