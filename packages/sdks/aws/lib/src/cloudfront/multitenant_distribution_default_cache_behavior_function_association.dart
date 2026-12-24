// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MultitenantDistributionDefaultCacheBehaviorFunctionAssociation({
  /// Specific event to trigger this function. Valid values: `viewer-request`, `origin-request`, `viewer-response`, `origin-response`.
  required final pulumi.Input<String> eventType,

  /// ARN of the CloudFront function.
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
