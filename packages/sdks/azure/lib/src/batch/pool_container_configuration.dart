// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pool_container_configuration_container_registry.dart';

class const PoolContainerConfiguration({
  /// A list of container image names to use, as would be specified by `docker pull`. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? containerImageNames,

  /// One or more `containerRegistries` blocks as defined below. Additional container registries from which container images can be pulled by the pool's VMs. Changing this forces a new resource to be created.
  final pulumi.Input<List<PoolContainerConfigurationContainerRegistry>?>?
  containerRegistries,

  /// The type of container configuration. Possible value is `DockerCompatible`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerImageNames': ?containerImageNames,
      'containerRegistries':
          ?pulumi.Input.mapOptionalInputValue<
            List<PoolContainerConfigurationContainerRegistry>,
            List<Map<String, dynamic>>
          >(
            containerRegistries,
            (value) =>
                pulumi.Input.encodeList<
                  PoolContainerConfigurationContainerRegistry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerImageNames: pulumi.decodeOptionalInput(
        map['containerImageNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      containerRegistries: pulumi.decodeOptionalInput(
        map['containerRegistries'],
        (value) => pulumi.decodeObjectList(
          value,
          PoolContainerConfigurationContainerRegistry.fromMap,
        ),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
