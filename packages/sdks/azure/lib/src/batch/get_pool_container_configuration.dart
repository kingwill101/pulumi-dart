// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pool_container_configuration_container_registry.dart';

class const GetPoolContainerConfiguration({
  /// A list of container image names to use, as would be specified by `docker pull`.
  required final pulumi.Input<List<String>> containerImageNames,

  /// Additional container registries from which container images can be pulled by the pool's VMs.
  required final pulumi.Input<
    List<GetPoolContainerConfigurationContainerRegistry>
  >
  containerRegistries,

  /// The type of container configuration.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerImageNames': containerImageNames,
      'containerRegistries':
          pulumi.Input.mapInputValue<
            List<GetPoolContainerConfigurationContainerRegistry>,
            List<Map<String, dynamic>>
          >(
            containerRegistries,
            (value) =>
                pulumi.Input.encodeList<
                  GetPoolContainerConfigurationContainerRegistry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerImageNames: pulumi.decodeInput(
        map['containerImageNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      containerRegistries: pulumi.decodeInput(
        map['containerRegistries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPoolContainerConfigurationContainerRegistry.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
