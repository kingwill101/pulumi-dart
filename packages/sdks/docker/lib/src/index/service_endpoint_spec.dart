// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_endpoint_spec_port.dart';

class const ServiceEndpointSpec({
  /// The mode of resolution to use for internal load balancing between tasks
  final pulumi.Input<String?>? mode,

  /// List of exposed ports that this service is accessible on from the outside. Ports can only be provided if 'vip' resolution mode is used
  final pulumi.Input<List<ServiceEndpointSpecPort>?>? ports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?mode,
      'ports':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceEndpointSpecPort>,
            List<Map<String, dynamic>>
          >(
            ports,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceEndpointSpecPort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      ports: pulumi.decodeOptionalInput(
        map['ports'],
        (value) =>
            pulumi.decodeObjectList(value, ServiceEndpointSpecPort.fromMap),
      ),
    );
  }
}
