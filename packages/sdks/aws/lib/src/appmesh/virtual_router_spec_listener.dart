// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_router_spec_listener_port_mapping.dart';

class const VirtualRouterSpecListener({
  /// Port mapping information for the listener. See `portMapping` Block for details.
  required final pulumi.Input<VirtualRouterSpecListenerPortMapping> portMapping,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'portMapping':
          pulumi.Input.mapInputValue<
            VirtualRouterSpecListenerPortMapping,
            Map<String, dynamic>
          >(portMapping, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      portMapping: pulumi.decodeObjectInput(
        map['portMapping'],
        VirtualRouterSpecListenerPortMapping.fromMap,
      ),
    );
  }
}
