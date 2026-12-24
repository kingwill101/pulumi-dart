// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsWebAppSlotLogsHttpLogsFileSystem({
  /// The retention period in days. A values of `0` means no retention.
  required final pulumi.Input<int> retentionInDays,

  /// The maximum size in megabytes that log files can use.
  required final pulumi.Input<int> retentionInMb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retentionInDays': retentionInDays,
      'retentionInMb': retentionInMb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retentionInDays: pulumi.decodeInput(
        map['retentionInDays'],
        pulumi.decodeInt,
      ),
      retentionInMb: pulumi.decodeInput(map['retentionInMb'], pulumi.decodeInt),
    );
  }
}
