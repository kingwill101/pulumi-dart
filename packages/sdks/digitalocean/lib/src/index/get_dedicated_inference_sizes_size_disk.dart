// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDedicatedInferenceSizesSizeDisk({
  /// The disk size in GiB.
  required final pulumi.Input<int> sizeGb,

  /// The disk type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sizeGb': sizeGb, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sizeGb: pulumi.decodeInput(map['sizeGb'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
