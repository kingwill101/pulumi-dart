// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BrokerSharedResource({
  /// DNS names through which the broker reaches the shared resource.
  final pulumi.Input<List<String>?>? dnsNames,

  /// ARN of the shared resource.
  final pulumi.Input<String?>? resourceArn,

  /// Status of the shared resource.
  final pulumi.Input<String?>? status,

  /// Type of the shared resource, either `RESOURCE_SHARE` or `RESOURCE`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsNames': ?dnsNames,
      'resourceArn': ?resourceArn,
      'status': ?status,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsNames: pulumi.decodeOptionalInput(
        map['dnsNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
