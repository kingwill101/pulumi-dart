// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_association_container_monitoring_configuration.dart';
import 'container_association_timeouts.dart';

/// Input properties used for looking up and filtering ContainerAssociation resources.
class const ContainerAssociationState({
  /// ARN of the container association.
  final pulumi.Input<String?>? containerAssociationArn,

  /// Name of the container association. You can't change the name after creation. Must be between 1 and 128 characters and contain only alphanumeric characters and hyphens.
  final pulumi.Input<String?>? containerAssociationName,

  /// One or more monitoring configurations, up to 5. See `containerMonitoringConfiguration` Block below.
  final pulumi.Input<
    List<ContainerAssociationContainerMonitoringConfiguration>?
  >?
  containerMonitoringConfigurations,

  /// Description of the container association.
  final pulumi.Input<String?>? description,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Number of CIDR blocks resolved from the monitored containers for this container association.
  final pulumi.Input<int?>? resolvedCidrCount,

  /// Map of resource tags to associate with the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<ContainerAssociationTimeouts?>? timeouts,

  /// Container orchestration platform for the clusters in this association. Valid values: `ECS`, `EKS`. You can't change the type after creation.
  final pulumi.Input<String?>? type,

  /// Token used for optimistic locking.
  final pulumi.Input<String?>? updateToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerAssociationArn': ?containerAssociationArn,
      'containerAssociationName': ?containerAssociationName,
      'containerMonitoringConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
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
      'resolvedCidrCount': ?resolvedCidrCount,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerAssociationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'type': ?type,
      'updateToken': ?updateToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerAssociationArn: pulumi.decodeOptionalInput(
        map['containerAssociationArn'],
        pulumi.decodeString,
      ),
      containerAssociationName: pulumi.decodeOptionalInput(
        map['containerAssociationName'],
        pulumi.decodeString,
      ),
      containerMonitoringConfigurations: pulumi.decodeOptionalInput(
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
      resolvedCidrCount: pulumi.decodeOptionalInput(
        map['resolvedCidrCount'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ContainerAssociationTimeouts.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updateToken: pulumi.decodeOptionalInput(
        map['updateToken'],
        pulumi.decodeString,
      ),
    );
  }
}
