// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_service_agent_pool_size_properties.dart';

/// Build service agent pool properties
class const BuildServiceAgentPoolProperties({
  /// build service agent pool size properties
  final pulumi.Input<BuildServiceAgentPoolSizeProperties?>? poolSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'poolSize':
          ?pulumi.Input.mapOptionalInputValue<
            BuildServiceAgentPoolSizeProperties,
            Map<String, dynamic>
          >(poolSize, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      poolSize: pulumi.decodeOptionalObjectInput(
        map['poolSize'],
        BuildServiceAgentPoolSizeProperties.fromMap,
      ),
    );
  }
}
