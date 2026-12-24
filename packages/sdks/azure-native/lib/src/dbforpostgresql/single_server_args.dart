import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_identity.dart';
import 'server_properties_for_default_create.dart';
import 'server_properties_for_geo_restore.dart';
import 'server_properties_for_replica.dart';
import 'server_properties_for_restore.dart';
import 'single_server_sku.dart';

/// {@template pulumi_dbforpostgresql_single_server_args_doc}
/// The set of arguments for SingleServer.
/// {@endtemplate}
/// {@macro pulumi_dbforpostgresql_single_server_args_doc}
class const SingleServerArgs({
  /// The Azure Active Directory identity of the server.
  final pulumi.Input<ResourceIdentity?>? identity,

  /// The location the resource resides in.
  final pulumi.Input<String?>? location,

  /// Properties of the server.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  final pulumi.Input<String?>? serverName,

  /// The SKU (pricing tier) of the server.
  final pulumi.Input<SingleServerSku?>? sku,

  /// Application-specific metadata in the form of key-value pairs.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  /// Typed view of [properties].
  pulumi.Output<SingleServerArgsPropertiesUnion> get propertiesValue =>
      pulumi.decodeUnionInput<SingleServerArgsPropertiesUnion>(
        properties,
        SingleServerArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
      'serverName': ?serverName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            SingleServerSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ResourceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeOptionalInput(
        map['serverName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        SingleServerSku.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

/// Typed variants selected by the 'createMode' wire property.
sealed class SingleServerArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SingleServerArgsPropertiesUnion item => item,
    ServerPropertiesForDefaultCreate item =>
      SingleServerArgsPropertiesUnionAsServerPropertiesForDefaultCreate(item),
    ServerPropertiesForGeoRestore item =>
      SingleServerArgsPropertiesUnionAsServerPropertiesForGeoRestore(item),
    ServerPropertiesForRestore item =>
      SingleServerArgsPropertiesUnionAsServerPropertiesForRestore(item),
    ServerPropertiesForReplica item =>
      SingleServerArgsPropertiesUnionAsServerPropertiesForReplica(item),
    Map map => pulumi.decodeObject(
      map,
      SingleServerArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException('Invalid SingleServerArgsPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['createMode']) {
    'Default' =>
      SingleServerArgsPropertiesUnionAsServerPropertiesForDefaultCreate(
        ServerPropertiesForDefaultCreate.fromMap(map),
      ),
    'GeoRestore' =>
      SingleServerArgsPropertiesUnionAsServerPropertiesForGeoRestore(
        ServerPropertiesForGeoRestore.fromMap(map),
      ),
    'PointInTimeRestore' =>
      SingleServerArgsPropertiesUnionAsServerPropertiesForRestore(
        ServerPropertiesForRestore.fromMap(map),
      ),
    'Replica' => SingleServerArgsPropertiesUnionAsServerPropertiesForReplica(
      ServerPropertiesForReplica.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown SingleServerArgsPropertiesUnion discriminator',
    ),
  };
}

final class const SingleServerArgsPropertiesUnionAsServerPropertiesForDefaultCreate(
  final ServerPropertiesForDefaultCreate value,
) extends SingleServerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'createMode': 'Default', ...value.toMap()};
}

final class const SingleServerArgsPropertiesUnionAsServerPropertiesForGeoRestore(
  final ServerPropertiesForGeoRestore value,
) extends SingleServerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'createMode': 'GeoRestore',
    ...value.toMap(),
  };
}

final class const SingleServerArgsPropertiesUnionAsServerPropertiesForRestore(
  final ServerPropertiesForRestore value,
) extends SingleServerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'createMode': 'PointInTimeRestore',
    ...value.toMap(),
  };
}

final class const SingleServerArgsPropertiesUnionAsServerPropertiesForReplica(
  final ServerPropertiesForReplica value,
) extends SingleServerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'createMode': 'Replica', ...value.toMap()};
}
