import 'package:pulumi/pulumi.dart' as pulumi;

import 'apache_tomcat_workload_instance_model_custom_properties.dart';
import 'iisworkload_instance_model_custom_properties.dart';

/// Workload instance model properties.
class const WorkloadInstanceModelProperties({
  /// Workload instance model custom properties.
  final pulumi.Input<dynamic>? customProperties,

  /// Gets or sets the display name.
  final pulumi.Input<String?>? displayName,

  /// Gets or Sets the master site name.
  final pulumi.Input<String?>? masterSiteName,

  /// Gets or sets the migrate agent id associated with the workload instance.
  final pulumi.Input<String?>? migrateAgentId,

  /// Gets or sets the workload instance name.
  final pulumi.Input<String?>? name,

  /// Gets or sets the source name.
  final pulumi.Input<String?>? sourceName,

  /// Gets or sets the source platform.
  final pulumi.Input<String?>? sourcePlatform,
}) {
  /// Typed view of [customProperties].
  pulumi.Output<WorkloadInstanceModelPropertiesCustomPropertiesUnion?>?
  get customPropertiesValue => switch (customProperties) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        WorkloadInstanceModelPropertiesCustomPropertiesUnion?
      >(
        input,
        (value) => value == null
            ? null
            : WorkloadInstanceModelPropertiesCustomPropertiesUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customProperties': ?customProperties,
      'displayName': ?displayName,
      'masterSiteName': ?masterSiteName,
      'migrateAgentId': ?migrateAgentId,
      'name': ?name,
      'sourceName': ?sourceName,
      'sourcePlatform': ?sourcePlatform,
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
      masterSiteName: pulumi.decodeOptionalInput(
        map['masterSiteName'],
        pulumi.decodeString,
      ),
      migrateAgentId: pulumi.decodeOptionalInput(
        map['migrateAgentId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sourceName: pulumi.decodeOptionalInput(
        map['sourceName'],
        pulumi.decodeString,
      ),
      sourcePlatform: pulumi.decodeOptionalInput(
        map['sourcePlatform'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'instanceType' wire property.
sealed class WorkloadInstanceModelPropertiesCustomPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    WorkloadInstanceModelPropertiesCustomPropertiesUnion item => item,
    ApacheTomcatWorkloadInstanceModelCustomProperties item =>
      WorkloadInstanceModelPropertiesCustomPropertiesUnionAsApacheTomcatWorkloadInstanceModelCustomProperties(
        item,
      ),
    IISWorkloadInstanceModelCustomProperties item =>
      WorkloadInstanceModelPropertiesCustomPropertiesUnionAsIISWorkloadInstanceModelCustomProperties(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      WorkloadInstanceModelPropertiesCustomPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid WorkloadInstanceModelPropertiesCustomPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'ApacheTomcatWorkloadInstanceModelCustomProperties' =>
      WorkloadInstanceModelPropertiesCustomPropertiesUnionAsApacheTomcatWorkloadInstanceModelCustomProperties(
        ApacheTomcatWorkloadInstanceModelCustomProperties.fromMap(map),
      ),
    'IISWorkloadInstanceModelCustomProperties' =>
      WorkloadInstanceModelPropertiesCustomPropertiesUnionAsIISWorkloadInstanceModelCustomProperties(
        IISWorkloadInstanceModelCustomProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown WorkloadInstanceModelPropertiesCustomPropertiesUnion discriminator',
    ),
  };
}

final class const WorkloadInstanceModelPropertiesCustomPropertiesUnionAsApacheTomcatWorkloadInstanceModelCustomProperties(
  final ApacheTomcatWorkloadInstanceModelCustomProperties value,
) extends WorkloadInstanceModelPropertiesCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'ApacheTomcatWorkloadInstanceModelCustomProperties',
    ...value.toMap(),
  };
}

final class const WorkloadInstanceModelPropertiesCustomPropertiesUnionAsIISWorkloadInstanceModelCustomProperties(
  final IISWorkloadInstanceModelCustomProperties value,
) extends WorkloadInstanceModelPropertiesCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'IISWorkloadInstanceModelCustomProperties',
    ...value.toMap(),
  };
}
