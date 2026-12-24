// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_stream_key_get_stream_key_args_doc}
/// Arguments for getStreamKey.
/// {@endtemplate}
/// {@macro pulumi_index_get_stream_key_get_stream_key_args_doc}
class const GetStreamKeyArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// The unique identifier for the signing key. Set it to select a key of the account. When it is not set, the account's only key is used. It is required when the account has several keys, since none is preferred.
  final pulumi.Input<String?>? keyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'keyId': ?keyId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      keyId: pulumi.decodeOptionalInput(map['keyId'], pulumi.decodeString),
    );
  }
}
