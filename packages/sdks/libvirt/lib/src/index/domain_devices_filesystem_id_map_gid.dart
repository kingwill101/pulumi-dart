// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesFilesystemIdMapGid({
  /// Specifies the number of group IDs to be mapped in the filesystem.
  required final pulumi.Input<double> count,

  /// Sets the starting group ID for mapping in the filesystem.
  required final pulumi.Input<double> start,

  /// Defines the target group ID for the mapping in the filesystem.
  required final pulumi.Input<double> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': count, 'start': start, 'target': target};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeNumber),
      start: pulumi.decodeInput(map['start'], pulumi.decodeNumber),
      target: pulumi.decodeInput(map['target'], pulumi.decodeNumber),
    );
  }
}
