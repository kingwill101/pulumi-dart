// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_router_spec_listener_port_mapping.dart';

class const GetVirtualRouterSpecListener({
  required final pulumi.Input<List<GetVirtualRouterSpecListenerPortMapping>>
  portMappings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'portMappings':
          pulumi.Input.mapInputValue<
            List<GetVirtualRouterSpecListenerPortMapping>,
            List<Map<String, dynamic>>
          >(
            portMappings,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualRouterSpecListenerPortMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      portMappings: pulumi.decodeInput(
        map['portMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualRouterSpecListenerPortMapping.fromMap,
        ),
      ),
    );
  }
}
