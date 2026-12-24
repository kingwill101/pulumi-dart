// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_flagship_flags_get_flagship_flags_args_doc}
/// Arguments for getFlagshipFlags.
/// {@endtemplate}
/// {@macro pulumi_index_get_flagship_flags_get_flagship_flags_args_doc}
class const GetFlagshipFlagsArgs({
  /// Cloudflare account ID that owns the Flagship app.
  required final pulumi.Input<String> accountId,

  /// Flagship app ID returned when the app was created.
  required final pulumi.Input<String> appId,

  /// Max items to return (1–200).
  final pulumi.Input<int?>? limit,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'appId': appId,
      'limit': ?limit,
      'maxItems': ?maxItems,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      limit: pulumi.decodeOptionalInput(map['limit'], pulumi.decodeInt),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
    );
  }
}
