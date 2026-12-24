// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_calls_turn_app_get_calls_turn_app_args_doc}
/// Arguments for getCallsTurnApp.
/// {@endtemplate}
/// {@macro pulumi_index_get_calls_turn_app_get_calls_turn_app_args_doc}
class const GetCallsTurnAppArgs({
  /// The account identifier tag.
  required final pulumi.Input<String> accountId,

  /// A Cloudflare-generated unique identifier for a item.
  required final pulumi.Input<String> keyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId, 'keyId': keyId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      keyId: pulumi.decodeInput(map['keyId'], pulumi.decodeString),
    );
  }
}
