// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_type_schema_resources_response.dart';

/// Instance type schema.
class const InstanceTypeSchemaResponse({
  /// Node Selector
  final pulumi.Input<Map<String, String>?>? nodeSelector,

  /// Resource requests/limits for this instance type
  final pulumi.Input<InstanceTypeSchemaResourcesResponse?>? resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeSelector': ?nodeSelector,
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceTypeSchemaResourcesResponse,
            Map<String, dynamic>
          >(resources, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeSelector: pulumi.decodeOptionalInput(
        map['nodeSelector'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resources: pulumi.decodeOptionalObjectInput(
        map['resources'],
        InstanceTypeSchemaResourcesResponse.fromMap,
      ),
    );
  }
}
