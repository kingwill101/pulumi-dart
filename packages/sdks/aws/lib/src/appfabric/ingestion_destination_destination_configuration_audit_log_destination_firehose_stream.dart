// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IngestionDestinationDestinationConfigurationAuditLogDestinationFirehoseStream({
  /// Name of the Amazon Data Firehose delivery stream.
  required final pulumi.Input<String> streamName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'streamName': streamName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      streamName: pulumi.decodeInput(map['streamName'], pulumi.decodeString),
    );
  }
}
