// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_stream_live_input_get_stream_live_input_args_doc}
/// Arguments for getStreamLiveInput.
/// {@endtemplate}
/// {@macro pulumi_index_get_stream_live_input_get_stream_live_input_args_doc}
class const GetStreamLiveInputArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// A unique identifier for a live input.
  required final pulumi.Input<String> liveInputIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'liveInputIdentifier': liveInputIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      liveInputIdentifier: pulumi.decodeInput(
        map['liveInputIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
