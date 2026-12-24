// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_calls_sfu_app_calls_sfu_app_args_doc}
/// The set of arguments for CallsSfuApp.
/// {@endtemplate}
/// {@macro pulumi_index_calls_sfu_app_calls_sfu_app_args_doc}
class const CallsSfuAppArgs({
  /// The account identifier tag.
  required final pulumi.Input<String> accountId,

  /// A Cloudflare-generated unique identifier for a item.
  final pulumi.Input<String?>? appId,

  /// A short description of a Realtime SFU app, not shown to end users.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'appId': ?appId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
