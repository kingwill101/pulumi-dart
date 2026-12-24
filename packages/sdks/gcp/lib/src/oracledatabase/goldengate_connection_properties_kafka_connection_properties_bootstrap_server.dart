// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesKafkaConnectionPropertiesBootstrapServer({
  /// The name or address of a host.
  required final pulumi.Input<String> host,

  /// The port of an endpoint usually specified for a connection.
  final pulumi.Input<int?>? port,

  /// The private IP address of the connection's endpoint in the customer's VCN,
  /// typically a database endpoint or a big data endpoint (e.g. Kafka bootstrap
  /// server). In case the privateIp is provided, the subnetId must also be
  /// provided. In case the privateIp (and the subnetId) is not provided it is
  /// assumed the datasource is publicly accessible. In case the connection is
  /// accessible only privately, the lack of privateIp will result in not being
  /// able to access the connection.
  final pulumi.Input<String?>? privateIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': host,
      'port': ?port,
      'privateIpAddress': ?privateIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
