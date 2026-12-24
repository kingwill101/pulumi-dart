// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceAttachmentPscServiceAttachmentId({
  /// (Output)
  /// The high 64 bits of the PSC service attachment ID.
  final pulumi.Input<String?>? high,

  /// (Output)
  /// The low 64 bits of the PSC service attachment ID.
  final pulumi.Input<String?>? low,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'high': ?high, 'low': ?low};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      high: pulumi.decodeOptionalInput(map['high'], pulumi.decodeString),
      low: pulumi.decodeOptionalInput(map['low'], pulumi.decodeString),
    );
  }
}
