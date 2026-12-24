import 'package:pulumi/pulumi.dart' as pulumi;

import 'apache_tomcat_aksworkload_deployment_model_custom_properties.dart';
import 'iisaksworkload_deployment_model_custom_properties.dart';
import 'workload_instance_model_properties.dart';

/// Workload deployment model properties.
class const WorkloadDeploymentModelProperties({
  /// Workload deployment model custom properties.
  final pulumi.Input<dynamic>? customProperties,

  /// Gets or sets the display name.
  final pulumi.Input<String?>? displayName,

  /// Gets or sets the deployment target platform.
  final pulumi.Input<dynamic>? targetPlatform,

  /// Workload instance model properties.
  final pulumi.Input<WorkloadInstanceModelProperties?>?
  workloadInstanceProperties,
}) {
  /// Typed view of [customProperties].
  pulumi.Output<WorkloadDeploymentModelPropertiesCustomPropertiesUnion?>?
  get customPropertiesValue => switch (customProperties) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        WorkloadDeploymentModelPropertiesCustomPropertiesUnion?
      >(
        input,
        (value) => value == null
            ? null
            : WorkloadDeploymentModelPropertiesCustomPropertiesUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customProperties': ?customProperties,
      'displayName': ?displayName,
      'targetPlatform': ?targetPlatform,
      'workloadInstanceProperties':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadInstanceModelProperties,
            Map<String, dynamic>
          >(workloadInstanceProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customProperties: pulumi.decodeOptionalInput(
        map['customProperties'],
        (value) => value,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      targetPlatform: pulumi.decodeOptionalInput(
        map['targetPlatform'],
        (value) => value,
      ),
      workloadInstanceProperties: pulumi.decodeOptionalObjectInput(
        map['workloadInstanceProperties'],
        WorkloadInstanceModelProperties.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'instanceType' wire property.
sealed class WorkloadDeploymentModelPropertiesCustomPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    WorkloadDeploymentModelPropertiesCustomPropertiesUnion item => item,
    ApacheTomcatAKSWorkloadDeploymentModelCustomProperties item =>
      WorkloadDeploymentModelPropertiesCustomPropertiesUnionAsApacheTomcatAKSWorkloadDeploymentModelCustomProperties(
        item,
      ),
    IISAKSWorkloadDeploymentModelCustomProperties item =>
      WorkloadDeploymentModelPropertiesCustomPropertiesUnionAsIISAKSWorkloadDeploymentModelCustomProperties(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      WorkloadDeploymentModelPropertiesCustomPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid WorkloadDeploymentModelPropertiesCustomPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'ApacheTomcatAKSWorkloadDeploymentModelCustomProperties' =>
      WorkloadDeploymentModelPropertiesCustomPropertiesUnionAsApacheTomcatAKSWorkloadDeploymentModelCustomProperties(
        ApacheTomcatAKSWorkloadDeploymentModelCustomProperties.fromMap(map),
      ),
    'IISAKSWorkloadDeploymentModelCustomProperties' =>
      WorkloadDeploymentModelPropertiesCustomPropertiesUnionAsIISAKSWorkloadDeploymentModelCustomProperties(
        IISAKSWorkloadDeploymentModelCustomProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown WorkloadDeploymentModelPropertiesCustomPropertiesUnion discriminator',
    ),
  };
}

final class const WorkloadDeploymentModelPropertiesCustomPropertiesUnionAsApacheTomcatAKSWorkloadDeploymentModelCustomProperties(
  final ApacheTomcatAKSWorkloadDeploymentModelCustomProperties value,
) extends WorkloadDeploymentModelPropertiesCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'ApacheTomcatAKSWorkloadDeploymentModelCustomProperties',
    ...value.toMap(),
  };
}

final class const WorkloadDeploymentModelPropertiesCustomPropertiesUnionAsIISAKSWorkloadDeploymentModelCustomProperties(
  final IISAKSWorkloadDeploymentModelCustomProperties value,
) extends WorkloadDeploymentModelPropertiesCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'IISAKSWorkloadDeploymentModelCustomProperties',
    ...value.toMap(),
  };
}
