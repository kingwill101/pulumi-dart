// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_endpoint_connection_psc_auto_connection.dart';

class const GetInstanceEndpointConnection({
  /// Detailed information of a PSC connection that is created through service connectivity automation.
  required final pulumi.Input<
    List<GetInstanceEndpointConnectionPscAutoConnection>
  >
  pscAutoConnections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pscAutoConnections':
          pulumi.Input.mapInputValue<
            List<GetInstanceEndpointConnectionPscAutoConnection>,
            List<Map<String, dynamic>>
          >(
            pscAutoConnections,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceEndpointConnectionPscAutoConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pscAutoConnections: pulumi.decodeInput(
        map['pscAutoConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceEndpointConnectionPscAutoConnection.fromMap,
        ),
      ),
    );
  }
}
