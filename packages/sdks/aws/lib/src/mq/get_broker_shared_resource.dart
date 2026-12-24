// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBrokerSharedResource({
  /// DNS names through which the broker reaches the shared resource.
  required final pulumi.Input<List<String>> dnsNames,

  /// ARN of the shared resource.
  required final pulumi.Input<String> resourceArn,

  /// Status of the shared resource.
  required final pulumi.Input<String> status,

  /// Type of the shared resource, either `RESOURCE_SHARE` or `RESOURCE`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsNames': dnsNames,
      'resourceArn': resourceArn,
      'status': status,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsNames: pulumi.decodeInput(
        map['dnsNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceArn: pulumi.decodeInput(map['resourceArn'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
