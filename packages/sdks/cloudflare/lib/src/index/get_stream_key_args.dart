// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_stream_key_get_stream_key_args_doc}
/// Arguments for getStreamKey.
/// {@endtemplate}
/// {@macro pulumi_index_get_stream_key_get_stream_key_args_doc}
class GetStreamKeyArgs {
  /// Identifier.
  final pulumi.Input<String?>? accountId;
  /// The unique identifier for the signing key. Set it to select a key of the account. When it is not set, the account's only key is used. It is required when the account has several keys, since none is preferred.
  final pulumi.Input<String?>? keyId;

  /// Creates a new [GetStreamKeyArgs].
  /// [accountId] Identifier.
  /// [keyId] The unique identifier for the signing key. Set it to select a key of the account. When it is not set, the account's only key is used. It is required when the account has several keys, since none is preferred.
  const GetStreamKeyArgs({
    this.accountId,
    this.keyId,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'keyId': ?keyId,
    };
  }

  factory GetStreamKeyArgs.fromMap(Map<String, dynamic> map) {
    return GetStreamKeyArgs(
      accountId: (() { final guardedValue = map['accountId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      keyId: (() { final guardedValue = map['keyId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
