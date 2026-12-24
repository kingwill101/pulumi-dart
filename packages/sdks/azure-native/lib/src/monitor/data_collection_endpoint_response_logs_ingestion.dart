// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The endpoint used by clients to ingest logs.
class const DataCollectionEndpointResponseLogsIngestion({
  /// The endpoint. This property is READ-ONLY.
  required final pulumi.Input<String> endpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endpoint': endpoint};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
    );
  }
}
