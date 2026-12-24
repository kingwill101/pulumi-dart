// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_endpoint_connection_psc_auto_connection.dart';

class const InstanceEndpointConnection({
  /// Detailed information of a PSC connection that is created through service connectivity automation.
  /// Structure is documented below.
  final pulumi.Input<InstanceEndpointConnectionPscAutoConnection?>?
  pscAutoConnection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pscAutoConnection':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceEndpointConnectionPscAutoConnection,
            Map<String, dynamic>
          >(pscAutoConnection, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pscAutoConnection: pulumi.decodeOptionalObjectInput(
        map['pscAutoConnection'],
        InstanceEndpointConnectionPscAutoConnection.fromMap,
      ),
    );
  }
}
