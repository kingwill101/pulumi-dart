// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreMemoryStreamDeliveryResourcesResourceKinesisContentConfiguration({
  /// Level of detail for streamed content. Valid values are `METADATA_ONLY` and `FULL_CONTENT`. Defaults to `METADATA_ONLY`.
  final pulumi.Input<String?>? level,

  /// Type of content to stream. Valid value is `MEMORY_RECORDS`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'level': ?level, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      level: pulumi.decodeOptionalInput(map['level'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
