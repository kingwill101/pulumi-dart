// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_memory_stream_delivery_resources_resource_kinesis.dart';

class const AgentcoreMemoryStreamDeliveryResourcesResource({
  /// Kinesis Data Stream configuration. See `kinesis` Block below.
  final pulumi.Input<AgentcoreMemoryStreamDeliveryResourcesResourceKinesis?>?
  kinesis,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kinesis':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreMemoryStreamDeliveryResourcesResourceKinesis,
            Map<String, dynamic>
          >(kinesis, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kinesis: pulumi.decodeOptionalObjectInput(
        map['kinesis'],
        AgentcoreMemoryStreamDeliveryResourcesResourceKinesis.fromMap,
      ),
    );
  }
}
