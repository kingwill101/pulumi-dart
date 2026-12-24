// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_flagship_app_flagship_app_args_doc}
/// The set of arguments for FlagshipApp.
/// {@endtemplate}
/// {@macro pulumi_index_flagship_app_flagship_app_args_doc}
class const FlagshipAppArgs({
  /// Cloudflare account ID that owns the Flagship app.
  required final pulumi.Input<String> accountId,

  /// Name of the Flagship app (1–64 letters, numbers, hyphens, or underscores).
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
