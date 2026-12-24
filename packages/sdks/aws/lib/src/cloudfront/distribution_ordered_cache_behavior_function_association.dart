// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionOrderedCacheBehaviorFunctionAssociation({
  /// Specific event to trigger this function. Valid values: `viewer-request` or `viewer-response`.
  required final pulumi.Input<String> eventType,

  /// ARN of the CloudFront function.
  ///
  /// #### `GRPC` config arguments
  required final pulumi.Input<String> functionArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventType': eventType,
      'functionArn': functionArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventType: pulumi.decodeInput(map['eventType'], pulumi.decodeString),
      functionArn: pulumi.decodeInput(map['functionArn'], pulumi.decodeString),
    );
  }
}
