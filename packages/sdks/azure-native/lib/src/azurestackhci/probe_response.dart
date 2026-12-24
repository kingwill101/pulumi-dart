// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'probe_properties_response.dart';

/// Load balancer health probes
class const ProbeResponse({
  /// name of the load balancer health probe
  required final pulumi.Input<String> name,

  /// load balancer rule properties
  required final pulumi.Input<ProbePropertiesResponse> properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'properties':
          pulumi.Input.mapInputValue<
            ProbePropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        ProbePropertiesResponse.fromMap,
      ),
    );
  }
}
