// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_calls_turn_app_calls_turn_app_args_doc}
/// The set of arguments for CallsTurnApp.
/// {@endtemplate}
/// {@macro pulumi_index_calls_turn_app_calls_turn_app_args_doc}
class const CallsTurnAppArgs({
  /// The account identifier tag.
  required final pulumi.Input<String> accountId,

  /// A Cloudflare-generated unique identifier for a item.
  final pulumi.Input<String?>? keyId,

  /// A short description of a TURN key, not shown to end users.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'keyId': ?keyId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      keyId: pulumi.decodeOptionalInput(map['keyId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
