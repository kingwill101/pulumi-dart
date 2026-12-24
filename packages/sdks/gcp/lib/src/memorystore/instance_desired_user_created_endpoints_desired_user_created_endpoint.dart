// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_desired_user_created_endpoints_desired_user_created_endpoint_connection.dart';

class const InstanceDesiredUserCreatedEndpointsDesiredUserCreatedEndpoint({
  /// Structure is documented below.
  final pulumi.Input<
    List<
      InstanceDesiredUserCreatedEndpointsDesiredUserCreatedEndpointConnection
    >?
  >?
  connections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connections':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              InstanceDesiredUserCreatedEndpointsDesiredUserCreatedEndpointConnection
            >,
            List<Map<String, dynamic>>
          >(
            connections,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceDesiredUserCreatedEndpointsDesiredUserCreatedEndpointConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connections: pulumi.decodeOptionalInput(
        map['connections'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceDesiredUserCreatedEndpointsDesiredUserCreatedEndpointConnection
              .fromMap,
        ),
      ),
    );
  }
}
