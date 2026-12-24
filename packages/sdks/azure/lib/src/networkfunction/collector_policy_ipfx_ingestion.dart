// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CollectorPolicyIpfxIngestion({
  /// A list of ingestion source resource IDs. Changing this forces a new Network Function Collector Policy to be created.
  required final pulumi.Input<List<String>> sourceResourceIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sourceResourceIds': sourceResourceIds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceResourceIds: pulumi.decodeInput(
        map['sourceResourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
