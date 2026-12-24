// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceAttachmentsServiceAttachmentPscServiceAttachmentId({
  /// The high 64 bits of the PSC service attachment ID.
  required final pulumi.Input<String> high,

  /// The low 64 bits of the PSC service attachment ID.
  required final pulumi.Input<String> low,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'high': high, 'low': low};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      high: pulumi.decodeInput(map['high'], pulumi.decodeString),
      low: pulumi.decodeInput(map['low'], pulumi.decodeString),
    );
  }
}
