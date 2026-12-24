// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AkriConnectorTemplateBucketizedAllocation properties.
class const AkriConnectorTemplateBucketizedAllocationResponse({
  /// The bucketized allocation of AEPs for connectors.
  required final pulumi.Input<int> bucketSize,

  /// AkriConnectorTemplateAllocationPolicy properties.
  /// Expected value is 'Bucketized'.
  required final pulumi.Input<String> policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucketSize': bucketSize, 'policy': policy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketSize: pulumi.decodeInput(map['bucketSize'], pulumi.decodeInt),
      policy: pulumi.decodeInput(map['policy'], pulumi.decodeString),
    );
  }
}
