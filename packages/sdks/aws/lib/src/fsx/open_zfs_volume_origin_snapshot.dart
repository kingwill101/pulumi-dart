// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OpenZfsVolumeOriginSnapshot({
  /// Specifies the strategy used when copying data from the snapshot to the new volume. Valid values are `CLONE`, `FULL_COPY`, `INCREMENTAL_COPY`.
  required final pulumi.Input<String> copyStrategy,

  /// The ARN of the origin snapshot.
  required final pulumi.Input<String> snapshotArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copyStrategy': copyStrategy,
      'snapshotArn': snapshotArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copyStrategy: pulumi.decodeInput(
        map['copyStrategy'],
        pulumi.decodeString,
      ),
      snapshotArn: pulumi.decodeInput(map['snapshotArn'], pulumi.decodeString),
    );
  }
}
