// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_association_container_monitoring_configuration.dart';
import 'container_association_timeouts.dart';

/// {@template pulumi_networkfirewall_container_association_container_association_args_doc}
/// The set of arguments for ContainerAssociation.
/// {@endtemplate}
/// {@macro pulumi_networkfirewall_container_association_container_association_args_doc}
class const ContainerAssociationArgs({
  /// Name of the container association. You can't change the name after creation. Must be between 1 and 128 characters and contain only alphanumeric characters and hyphens.
  required final pulumi.Input<String> containerAssociationName,

  /// One or more monitoring configurations, up to 5. See `containerMonitoringConfiguration` Block below.
  required final pulumi.Input<
    List<ContainerAssociationContainerMonitoringConfiguration>
  >
  containerMonitoringConfigurations,

  /// Description of the container association.
  final pulumi.Input<String?>? description,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of resource tags to associate with the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<ContainerAssociationTimeouts?>? timeouts,

  /// Container orchestration platform for the clusters in this association. Valid values: `ECS`, `EKS`. You can't change the type after creation.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerAssociationName': containerAssociationName,
      'containerMonitoringConfigurations':
          pulumi.Input.mapInputValue<
            List<ContainerAssociationContainerMonitoringConfiguration>,
            List<Map<String, dynamic>>
          >(
            containerMonitoringConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerAssociationContainerMonitoringConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerAssociationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerAssociationName: pulumi.decodeInput(
        map['containerAssociationName'],
        pulumi.decodeString,
      ),
      containerMonitoringConfigurations: pulumi.decodeInput(
        map['containerMonitoringConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ContainerAssociationContainerMonitoringConfiguration.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ContainerAssociationTimeouts.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
