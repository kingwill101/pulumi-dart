// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_endpoint_connection.dart';

class const InstanceEndpoint({
  /// A group of PSC connections. They are created in the same VPC network, one for each service attachment in the cluster.
  /// Structure is documented below.
  final pulumi.Input<List<InstanceEndpointConnection>?>? connections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connections':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceEndpointConnection>,
            List<Map<String, dynamic>>
          >(
            connections,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceEndpointConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connections: pulumi.decodeOptionalInput(
        map['connections'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceEndpointConnection.fromMap),
      ),
    );
  }
}
