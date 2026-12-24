// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_memory_stream_delivery_resources_resource.dart';

class const AgentcoreMemoryStreamDeliveryResources({
  /// List of stream delivery resource configurations. See `resource` Block below.
  final pulumi.Input<AgentcoreMemoryStreamDeliveryResourcesResource?>? resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resource':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreMemoryStreamDeliveryResourcesResource,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resource: pulumi.decodeOptionalObjectInput(
        map['resource'],
        AgentcoreMemoryStreamDeliveryResourcesResource.fromMap,
      ),
    );
  }
}
