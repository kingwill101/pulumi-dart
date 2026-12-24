// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_init_container_security.dart';
import 'group_init_container_volume.dart';

class const GroupInitContainer({
  /// A list of commands which should be run on the container. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? commands,

  /// A list of environment variables to be set on the container. Specified as a map of name/value pairs. Changing this forces a new resource to be created.
  final pulumi.Input<Map<String, String>?>? environmentVariables,

  /// The container image name. Changing this forces a new resource to be created.
  required final pulumi.Input<String> image,

  /// Specifies the name of the Container. Changing this forces a new resource to be created.
  required final pulumi.Input<String> name,

  /// A list of sensitive environment variables to be set on the container. Specified as a map of name/value pairs. Changing this forces a new resource to be created.
  final pulumi.Input<Map<String, String>?>? secureEnvironmentVariables,

  /// The definition of the security context for this container as documented in the `security` block below. Changing this forces a new resource to be created.
  final pulumi.Input<List<GroupInitContainerSecurity>?>? securities,

  /// The definition of a volume mount for this container as documented in the `volume` block below. Changing this forces a new resource to be created.
  final pulumi.Input<List<GroupInitContainerVolume>?>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commands': ?commands,
      'environmentVariables': ?environmentVariables,
      'image': image,
      'name': name,
      'secureEnvironmentVariables': ?secureEnvironmentVariables,
      'securities':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupInitContainerSecurity>,
            List<Map<String, dynamic>>
          >(
            securities,
            (value) =>
                pulumi.Input.encodeList<
                  GroupInitContainerSecurity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'volumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupInitContainerVolume>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  GroupInitContainerVolume,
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
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      secureEnvironmentVariables: pulumi.decodeOptionalInput(
        map['secureEnvironmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      securities: pulumi.decodeOptionalInput(
        map['securities'],
        (value) =>
            pulumi.decodeObjectList(value, GroupInitContainerSecurity.fromMap),
      ),
      volumes: pulumi.decodeOptionalInput(
        map['volumes'],
        (value) =>
            pulumi.decodeObjectList(value, GroupInitContainerVolume.fromMap),
      ),
    );
  }
}
