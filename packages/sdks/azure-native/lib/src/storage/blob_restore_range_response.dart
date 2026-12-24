// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Blob range
class const BlobRestoreRangeResponse({
  /// Blob end range. This is exclusive. Empty means account end.
  required final pulumi.Input<String> endRange,

  /// Blob start range. This is inclusive. Empty means account start.
  required final pulumi.Input<String> startRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endRange': endRange, 'startRange': startRange};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endRange: pulumi.decodeInput(map['endRange'], pulumi.decodeString),
      startRange: pulumi.decodeInput(map['startRange'], pulumi.decodeString),
    );
  }
}
