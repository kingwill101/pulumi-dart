// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class DeploymentResourceConfigurationResponse {
  /// Optional number of instances or nodes used by the compute target.
  final pulumi.Input<int?>? instanceCount;

  /// Optional type of VM used as supported by the compute target.
  final pulumi.Input<String?>? instanceType;

  /// Additional properties bag.
  final pulumi.Input<Map<String, dynamic>?>? properties;

  /// Creates a new [DeploymentResourceConfigurationResponse].
  /// [instanceCount] Optional number of instances or nodes used by the compute target.
  /// [instanceType] Optional type of VM used as supported by the compute target.
  /// [properties] Additional properties bag.
  new({pulumi.Input<int?>? instanceCount, this.instanceType, this.properties})
    : instanceCount = instanceCount ?? pulumi.Input.fromValue(1);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceCount': ?instanceCount,
      'instanceType': ?instanceType,
      'properties': ?properties,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
    );
  }
}
