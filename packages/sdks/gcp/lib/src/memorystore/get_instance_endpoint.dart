// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_endpoint_connection.dart';

class const GetInstanceEndpoint({
  /// A group of PSC connections. They are created in the same VPC network, one for each service attachment in the cluster.
  required final pulumi.Input<List<GetInstanceEndpointConnection>> connections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connections':
          pulumi.Input.mapInputValue<
            List<GetInstanceEndpointConnection>,
            List<Map<String, dynamic>>
          >(
            connections,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceEndpointConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connections: pulumi.decodeInput(
        map['connections'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceEndpointConnection.fromMap,
        ),
      ),
    );
  }
}
