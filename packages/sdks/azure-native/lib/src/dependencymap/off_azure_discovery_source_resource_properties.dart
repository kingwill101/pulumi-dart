// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// OffAzure discovery source resource properties
class const OffAzureDiscoverySourceResourceProperties({
  /// Source ArmId of Discovery Source resource
  required final pulumi.Input<String> sourceId,

  /// Source type of the discoverySource
  /// Expected value is 'OffAzure'.
  required final pulumi.Input<String> sourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sourceId': sourceId, 'sourceType': sourceType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceId: pulumi.decodeInput(map['sourceId'], pulumi.decodeString),
      sourceType: pulumi.decodeInput(map['sourceType'], pulumi.decodeString),
    );
  }
}
