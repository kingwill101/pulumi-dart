import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity.dart';
import 'network_function_value_with_secrets.dart';
import 'network_function_value_without_secrets.dart';

/// {@template pulumi_hybridnetwork_network_function_args_doc}
/// The set of arguments for NetworkFunction.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_network_function_args_doc}
class const NetworkFunctionArgs({
  /// The managed identity of the network function.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Resource name for the network function resource.
  final pulumi.Input<String?>? networkFunctionName,

  /// Network function properties.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  /// Typed view of [properties].
  pulumi.Output<NetworkFunctionArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<NetworkFunctionArgsPropertiesUnion?>(
            input,
            (value) => value == null
                ? null
                : NetworkFunctionArgsPropertiesUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'networkFunctionName': ?networkFunctionName,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkFunctionName: pulumi.decodeOptionalInput(
        map['networkFunctionName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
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

/// Typed variants selected by the 'configurationType' wire property.
sealed class NetworkFunctionArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    NetworkFunctionArgsPropertiesUnion item => item,
    NetworkFunctionValueWithoutSecrets item =>
      NetworkFunctionArgsPropertiesUnionAsNetworkFunctionValueWithoutSecrets(
        item,
      ),
    NetworkFunctionValueWithSecrets item =>
      NetworkFunctionArgsPropertiesUnionAsNetworkFunctionValueWithSecrets(item),
    Map map => pulumi.decodeObject(
      map,
      NetworkFunctionArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid NetworkFunctionArgsPropertiesUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['configurationType']) {
    'Open' =>
      NetworkFunctionArgsPropertiesUnionAsNetworkFunctionValueWithoutSecrets(
        NetworkFunctionValueWithoutSecrets.fromMap(map),
      ),
    'Secret' =>
      NetworkFunctionArgsPropertiesUnionAsNetworkFunctionValueWithSecrets(
        NetworkFunctionValueWithSecrets.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown NetworkFunctionArgsPropertiesUnion discriminator',
    ),
  };
}

final class const NetworkFunctionArgsPropertiesUnionAsNetworkFunctionValueWithoutSecrets(
  final NetworkFunctionValueWithoutSecrets value,
) extends NetworkFunctionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'configurationType': 'Open',
    ...value.toMap(),
  };
}

final class const NetworkFunctionArgsPropertiesUnionAsNetworkFunctionValueWithSecrets(
  final NetworkFunctionValueWithSecrets value,
) extends NetworkFunctionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'configurationType': 'Secret',
    ...value.toMap(),
  };
}
