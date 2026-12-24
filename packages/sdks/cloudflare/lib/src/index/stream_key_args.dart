// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_stream_key_stream_key_args_doc}
/// The set of arguments for StreamKey.
/// {@endtemplate}
/// {@macro pulumi_index_stream_key_stream_key_args_doc}
class const StreamKeyArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
    );
  }
}
