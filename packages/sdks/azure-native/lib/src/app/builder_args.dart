// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_registry.dart';
import 'managed_service_identity.dart';

/// {@template pulumi_app_builder_args_doc}
/// The set of arguments for Builder.
/// {@endtemplate}
/// {@macro pulumi_app_builder_args_doc}
class const BuilderArgs({
  /// The name of the builder.
  final pulumi.Input<String?>? builderName,

  /// List of mappings of container registries and the managed identity used to connect to it.
  final pulumi.Input<List<ContainerRegistry>?>? containerRegistries,

  /// Resource ID of the container apps environment that the builder is associated with.
  required final pulumi.Input<String> environmentId,

  /// The managed service identities assigned to this resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builderName': ?builderName,
      'containerRegistries':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContainerRegistry>,
            List<Map<String, dynamic>>
          >(
            containerRegistries,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerRegistry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'environmentId': environmentId,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builderName: pulumi.decodeOptionalInput(
        map['builderName'],
        pulumi.decodeString,
      ),
      containerRegistries: pulumi.decodeOptionalInput(
        map['containerRegistries'],
        (value) => pulumi.decodeObjectList(value, ContainerRegistry.fromMap),
      ),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
