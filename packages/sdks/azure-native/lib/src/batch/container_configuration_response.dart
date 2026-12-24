// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_registry_response.dart';

/// The configuration for container-enabled pools.
class const ContainerConfigurationResponse({
  /// This is the full image reference, as would be specified to "docker pull". An image will be sourced from the default Docker registry unless the image is fully qualified with an alternative registry.
  final pulumi.Input<List<String>?>? containerImageNames,

  /// If any images must be downloaded from a private registry which requires credentials, then those credentials must be provided here.
  final pulumi.Input<List<ContainerRegistryResponse>?>? containerRegistries,

  /// The container technology to be used.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerImageNames': ?containerImageNames,
      'containerRegistries':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContainerRegistryResponse>,
            List<Map<String, dynamic>>
          >(
            containerRegistries,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerRegistryResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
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
        (value) =>
            pulumi.decodeObjectList(value, ContainerRegistryResponse.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
