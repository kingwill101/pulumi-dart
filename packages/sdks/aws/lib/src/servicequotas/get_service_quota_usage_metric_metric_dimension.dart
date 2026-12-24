// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceQuotaUsageMetricMetricDimension({
  required final pulumi.Input<String> class_,
  required final pulumi.Input<String> resource,
  required final pulumi.Input<String> service,
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'class': class_,
      'resource': resource,
      'service': service,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      class_: pulumi.decodeInput(map['class'], pulumi.decodeString),
      resource: pulumi.decodeInput(map['resource'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
