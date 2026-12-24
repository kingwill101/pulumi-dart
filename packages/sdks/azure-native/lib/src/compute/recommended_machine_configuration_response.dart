// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_range_response.dart';

/// The properties describe the recommended machine configuration for this Image Definition. These properties are updatable.
class const RecommendedMachineConfigurationResponse({
  /// Describes the resource range.
  final pulumi.Input<ResourceRangeResponse?>? memory,

  /// Describes the resource range.
  final pulumi.Input<ResourceRangeResponse?>? vCPUs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'memory':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceRangeResponse,
            Map<String, dynamic>
          >(memory, (value) => value.toMap()),
      'vCPUs':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceRangeResponse,
            Map<String, dynamic>
          >(vCPUs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      memory: pulumi.decodeOptionalObjectInput(
        map['memory'],
        ResourceRangeResponse.fromMap,
      ),
      vCPUs: pulumi.decodeOptionalObjectInput(
        map['vCPUs'],
        ResourceRangeResponse.fromMap,
      ),
    );
  }
}
