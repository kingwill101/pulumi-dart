// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamingbufferResponse({
  /// A lower-bound estimate of the number of bytes currently in the streaming buffer.
  required final pulumi.Input<String> estimatedBytes,

  /// A lower-bound estimate of the number of rows currently in the streaming buffer.
  required final pulumi.Input<String> estimatedRows,

  /// Contains the timestamp of the oldest entry in the streaming buffer, in milliseconds since the epoch, if the streaming buffer is available.
  required final pulumi.Input<String> oldestEntryTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'estimatedBytes': estimatedBytes,
      'estimatedRows': estimatedRows,
      'oldestEntryTime': oldestEntryTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      estimatedBytes: pulumi.decodeInput(
        map['estimatedBytes'],
        pulumi.decodeString,
      ),
      estimatedRows: pulumi.decodeInput(
        map['estimatedRows'],
        pulumi.decodeString,
      ),
      oldestEntryTime: pulumi.decodeInput(
        map['oldestEntryTime'],
        pulumi.decodeString,
      ),
    );
  }
}
