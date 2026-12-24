// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_flagship_app_get_flagship_app_args_doc}
/// Arguments for getFlagshipApp.
/// {@endtemplate}
/// {@macro pulumi_index_get_flagship_app_get_flagship_app_args_doc}
class const GetFlagshipAppArgs({
  /// Cloudflare account ID that owns the Flagship app.
  required final pulumi.Input<String> accountId,

  /// Flagship app ID returned when the app was created.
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
