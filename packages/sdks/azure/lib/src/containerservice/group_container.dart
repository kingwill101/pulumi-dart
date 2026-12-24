// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_container_liveness_probe.dart';
import 'group_container_port.dart';
import 'group_container_readiness_probe.dart';
import 'group_container_security.dart';
import 'group_container_volume.dart';

class const GroupContainer({
  /// A list of commands which should be run on the container. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? commands,

  /// The required number of CPU cores of the containers. Changing this forces a new resource to be created.
  required final pulumi.Input<double> cpu,

  /// The upper limit of the number of CPU cores of the containers.
  final pulumi.Input<double?>? cpuLimit,

  /// A list of environment variables to be set on the container. Specified as a map of name/value pairs. Changing this forces a new resource to be created.
  final pulumi.Input<Map<String, String>?>? environmentVariables,

  /// The container image name. Changing this forces a new resource to be created.
  required final pulumi.Input<String> image,

  /// The definition of a readiness probe for this container as documented in the `livenessProbe` block below. Changing this forces a new resource to be created.
  final pulumi.Input<GroupContainerLivenessProbe?>? livenessProbe,

  /// The required memory of the containers in GB. Changing this forces a new resource to be created.
  required final pulumi.Input<double> memory,

  /// The upper limit of the memory of the containers in GB.
  final pulumi.Input<double?>? memoryLimit,

  /// Specifies the name of the Container. Changing this forces a new resource to be created.
  required final pulumi.Input<String> name,

  /// A set of public ports for the container. Changing this forces a new resource to be created. Set as documented in the `ports` block below.
  final pulumi.Input<List<GroupContainerPort>?>? ports,

  /// The definition of a readiness probe for this container as documented in the `readinessProbe` block below. Changing this forces a new resource to be created.
  final pulumi.Input<GroupContainerReadinessProbe?>? readinessProbe,

  /// A list of sensitive environment variables to be set on the container. Specified as a map of name/value pairs. Changing this forces a new resource to be created.
  final pulumi.Input<Map<String, String>?>? secureEnvironmentVariables,

  /// The definition of the security context for this container as documented in the `security` block below. Changing this forces a new resource to be created.
  final pulumi.Input<List<GroupContainerSecurity>?>? securities,

  /// The definition of a volume mount for this container as documented in the `volume` block below. Changing this forces a new resource to be created.
  final pulumi.Input<List<GroupContainerVolume>?>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commands': ?commands,
      'cpu': cpu,
      'cpuLimit': ?cpuLimit,
      'environmentVariables': ?environmentVariables,
      'image': image,
      'livenessProbe':
          ?pulumi.Input.mapOptionalInputValue<
            GroupContainerLivenessProbe,
            Map<String, dynamic>
          >(livenessProbe, (value) => value.toMap()),
      'memory': memory,
      'memoryLimit': ?memoryLimit,
      'name': name,
      'ports':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupContainerPort>,
            List<Map<String, dynamic>>
          >(
            ports,
            (value) =>
                pulumi.Input.encodeList<
                  GroupContainerPort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'readinessProbe':
          ?pulumi.Input.mapOptionalInputValue<
            GroupContainerReadinessProbe,
            Map<String, dynamic>
          >(readinessProbe, (value) => value.toMap()),
      'secureEnvironmentVariables': ?secureEnvironmentVariables,
      'securities':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupContainerSecurity>,
            List<Map<String, dynamic>>
          >(
            securities,
            (value) =>
                pulumi.Input.encodeList<
                  GroupContainerSecurity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'volumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupContainerVolume>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  GroupContainerVolume,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commands: pulumi.decodeOptionalInput(
        map['commands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cpu: pulumi.decodeInput(map['cpu'], pulumi.decodeNumber),
      cpuLimit: pulumi.decodeOptionalInput(
        map['cpuLimit'],
        pulumi.decodeNumber,
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      livenessProbe: pulumi.decodeOptionalObjectInput(
        map['livenessProbe'],
        GroupContainerLivenessProbe.fromMap,
      ),
      memory: pulumi.decodeInput(map['memory'], pulumi.decodeNumber),
      memoryLimit: pulumi.decodeOptionalInput(
        map['memoryLimit'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ports: pulumi.decodeOptionalInput(
        map['ports'],
        (value) => pulumi.decodeObjectList(value, GroupContainerPort.fromMap),
      ),
      readinessProbe: pulumi.decodeOptionalObjectInput(
        map['readinessProbe'],
        GroupContainerReadinessProbe.fromMap,
      ),
      secureEnvironmentVariables: pulumi.decodeOptionalInput(
        map['secureEnvironmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      securities: pulumi.decodeOptionalInput(
        map['securities'],
        (value) =>
            pulumi.decodeObjectList(value, GroupContainerSecurity.fromMap),
      ),
      volumes: pulumi.decodeOptionalInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(value, GroupContainerVolume.fromMap),
      ),
    );
  }
}
