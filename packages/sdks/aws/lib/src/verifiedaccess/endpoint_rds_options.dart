// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointRdsOptions({
  /// IP port number.
  final pulumi.Input<int?>? port,

  /// Protocol. Currently `tcp` is supported.
  final pulumi.Input<String?>? protocol,

  /// ARN of the RDS cluster.
  final pulumi.Input<String?>? rdsDbClusterArn,

  /// ARN of the RDS instance.
  final pulumi.Input<String?>? rdsDbInstanceArn,

  /// ARN of the RDS proxy.
  final pulumi.Input<String?>? rdsDbProxyArn,

  /// RDS endpoint.
  final pulumi.Input<String?>? rdsEndpoint,

  /// IDs of the subnets.
  final pulumi.Input<List<String>?>? subnetIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'port': ?port,
      'protocol': ?protocol,
      'rdsDbClusterArn': ?rdsDbClusterArn,
      'rdsDbInstanceArn': ?rdsDbInstanceArn,
      'rdsDbProxyArn': ?rdsDbProxyArn,
      'rdsEndpoint': ?rdsEndpoint,
      'subnetIds': ?subnetIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      rdsDbClusterArn: pulumi.decodeOptionalInput(
        map['rdsDbClusterArn'],
        pulumi.decodeString,
      ),
      rdsDbInstanceArn: pulumi.decodeOptionalInput(
        map['rdsDbInstanceArn'],
        pulumi.decodeString,
      ),
      rdsDbProxyArn: pulumi.decodeOptionalInput(
        map['rdsDbProxyArn'],
        pulumi.decodeString,
      ),
      rdsEndpoint: pulumi.decodeOptionalInput(
        map['rdsEndpoint'],
        pulumi.decodeString,
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
