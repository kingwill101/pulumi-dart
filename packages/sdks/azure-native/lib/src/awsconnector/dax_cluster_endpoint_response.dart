// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Endpoint
class const DaxClusterEndpointResponse({
  /// &lt;p&gt;The DNS hostname of the endpoint.&lt;/p&gt;
  final pulumi.Input<String?>? address,

  /// &lt;p&gt;The port number that applications should use to connect to the endpoint.&lt;/p&gt;
  final pulumi.Input<int?>? port,

  /// &lt;p&gt;The URL that applications should use to connect to the endpoint. The default ports are 8111 for the 'dax' protocol and 9111 for the 'daxs' protocol.&lt;/p&gt;
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'address': ?address, 'port': ?port, 'url': ?url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
