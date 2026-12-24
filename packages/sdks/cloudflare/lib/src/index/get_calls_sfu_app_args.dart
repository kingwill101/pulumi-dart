// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_calls_sfu_app_get_calls_sfu_app_args_doc}
/// Arguments for getCallsSfuApp.
/// {@endtemplate}
/// {@macro pulumi_index_get_calls_sfu_app_get_calls_sfu_app_args_doc}
class const GetCallsSfuAppArgs({
  /// The account identifier tag.
  required final pulumi.Input<String> accountId,

  /// A Cloudflare-generated unique identifier for a item.
  required final pulumi.Input<String> appId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId, 'appId': appId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
    );
  }
}
