import 'package:pulumi/pulumi.dart' as pulumi;

import 'containerized_network_function_definition_version.dart';
import 'virtual_network_function_network_function_definition_version.dart';

/// {@template pulumi_hybridnetwork_network_function_definition_version_args_doc}
/// The set of arguments for NetworkFunctionDefinitionVersion.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_network_function_definition_version_args_doc}
class const NetworkFunctionDefinitionVersionArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the network function definition group.
  required final pulumi.Input<String> networkFunctionDefinitionGroupName,

  /// The name of the network function definition version. The name should conform to the SemVer 2.0.0 specification: https://semver.org/spec/v2.0.0.html.
  final pulumi.Input<String?>? networkFunctionDefinitionVersionName,

  /// Network function definition version properties.
  final pulumi.Input<dynamic>? properties,

  /// The name of the publisher.
  required final pulumi.Input<String> publisherName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  /// Typed view of [properties].
  pulumi.Output<NetworkFunctionDefinitionVersionArgsPropertiesUnion?>?
  get propertiesValue => switch (properties) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        NetworkFunctionDefinitionVersionArgsPropertiesUnion?
      >(
        input,
        (value) => value == null
            ? null
            : NetworkFunctionDefinitionVersionArgsPropertiesUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'networkFunctionDefinitionGroupName': networkFunctionDefinitionGroupName,
      'networkFunctionDefinitionVersionName':
          ?networkFunctionDefinitionVersionName,
      'properties': ?properties,
      'publisherName': publisherName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkFunctionDefinitionGroupName: pulumi.decodeInput(
        map['networkFunctionDefinitionGroupName'],
        pulumi.decodeString,
      ),
      networkFunctionDefinitionVersionName: pulumi.decodeOptionalInput(
        map['networkFunctionDefinitionVersionName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      publisherName: pulumi.decodeInput(
        map['publisherName'],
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

/// Typed variants selected by the 'networkFunctionType' wire property.
sealed class NetworkFunctionDefinitionVersionArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    NetworkFunctionDefinitionVersionArgsPropertiesUnion item => item,
    ContainerizedNetworkFunctionDefinitionVersion item =>
      NetworkFunctionDefinitionVersionArgsPropertiesUnionAsContainerizedNetworkFunctionDefinitionVersion(
        item,
      ),
    VirtualNetworkFunctionNetworkFunctionDefinitionVersion item =>
      NetworkFunctionDefinitionVersionArgsPropertiesUnionAsVirtualNetworkFunctionNetworkFunctionDefinitionVersion(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      NetworkFunctionDefinitionVersionArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid NetworkFunctionDefinitionVersionArgsPropertiesUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['networkFunctionType']) {
    'ContainerizedNetworkFunction' =>
      NetworkFunctionDefinitionVersionArgsPropertiesUnionAsContainerizedNetworkFunctionDefinitionVersion(
        ContainerizedNetworkFunctionDefinitionVersion.fromMap(map),
      ),
    'VirtualNetworkFunction' =>
      NetworkFunctionDefinitionVersionArgsPropertiesUnionAsVirtualNetworkFunctionNetworkFunctionDefinitionVersion(
        VirtualNetworkFunctionNetworkFunctionDefinitionVersion.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown NetworkFunctionDefinitionVersionArgsPropertiesUnion discriminator',
    ),
  };
}

final class const NetworkFunctionDefinitionVersionArgsPropertiesUnionAsContainerizedNetworkFunctionDefinitionVersion(
  final ContainerizedNetworkFunctionDefinitionVersion value,
) extends NetworkFunctionDefinitionVersionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'networkFunctionType': 'ContainerizedNetworkFunction',
    ...value.toMap(),
  };
}

final class const NetworkFunctionDefinitionVersionArgsPropertiesUnionAsVirtualNetworkFunctionNetworkFunctionDefinitionVersion(
  final VirtualNetworkFunctionNetworkFunctionDefinitionVersion value,
) extends NetworkFunctionDefinitionVersionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'networkFunctionType': 'VirtualNetworkFunction',
    ...value.toMap(),
  };
}
