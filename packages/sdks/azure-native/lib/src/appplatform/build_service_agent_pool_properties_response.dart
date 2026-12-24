// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_service_agent_pool_size_properties_response.dart';

/// Build service agent pool properties
class const BuildServiceAgentPoolPropertiesResponse({
  /// build service agent pool size properties
  final pulumi.Input<BuildServiceAgentPoolSizePropertiesResponse?>? poolSize,

  /// Provisioning state of the build service agent pool
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'poolSize':
          ?pulumi.Input.mapOptionalInputValue<
            BuildServiceAgentPoolSizePropertiesResponse,
            Map<String, dynamic>
          >(poolSize, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      poolSize: pulumi.decodeOptionalObjectInput(
        map['poolSize'],
        BuildServiceAgentPoolSizePropertiesResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
