import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_properties_for_default_create.dart';
import 'server_properties_for_geo_restore.dart';
import 'server_properties_for_replica.dart';
import 'server_properties_for_restore.dart';
import 'sku.dart';

/// {@template pulumi_dbformariadb_server_args_doc}
/// The set of arguments for Server.
/// {@endtemplate}
/// {@macro pulumi_dbformariadb_server_args_doc}
class const ServerArgs({
  /// The location the resource resides in.
  final pulumi.Input<String?>? location,

  /// Properties of the server.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  final pulumi.Input<String?>? serverName,

  /// The SKU (pricing tier) of the server.
  final pulumi.Input<Sku?>? sku,

  /// Application-specific metadata in the form of key-value pairs.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  /// Typed view of [properties].
  pulumi.Output<ServerArgsPropertiesUnion> get propertiesValue =>
      pulumi.decodeUnionInput<ServerArgsPropertiesUnion>(
        properties,
        ServerArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
      'serverName': ?serverName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

/// Typed variants selected by the 'createMode' wire property.
sealed class ServerArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ServerArgsPropertiesUnion item => item,
    ServerPropertiesForDefaultCreate item =>
      ServerArgsPropertiesUnionAsServerPropertiesForDefaultCreate(item),
    ServerPropertiesForGeoRestore item =>
      ServerArgsPropertiesUnionAsServerPropertiesForGeoRestore(item),
    ServerPropertiesForRestore item =>
      ServerArgsPropertiesUnionAsServerPropertiesForRestore(item),
    ServerPropertiesForReplica item =>
      ServerArgsPropertiesUnionAsServerPropertiesForReplica(item),
    Map map => pulumi.decodeObject(map, ServerArgsPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid ServerArgsPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['createMode']) {
    'Default' => ServerArgsPropertiesUnionAsServerPropertiesForDefaultCreate(
      ServerPropertiesForDefaultCreate.fromMap(map),
    ),
    'GeoRestore' => ServerArgsPropertiesUnionAsServerPropertiesForGeoRestore(
      ServerPropertiesForGeoRestore.fromMap(map),
    ),
    'PointInTimeRestore' =>
      ServerArgsPropertiesUnionAsServerPropertiesForRestore(
        ServerPropertiesForRestore.fromMap(map),
      ),
    'Replica' => ServerArgsPropertiesUnionAsServerPropertiesForReplica(
      ServerPropertiesForReplica.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ServerArgsPropertiesUnion discriminator',
    ),
  };
}

final class const ServerArgsPropertiesUnionAsServerPropertiesForDefaultCreate(
  final ServerPropertiesForDefaultCreate value,
) extends ServerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'createMode': 'Default', ...value.toMap()};
}

final class const ServerArgsPropertiesUnionAsServerPropertiesForGeoRestore(
  final ServerPropertiesForGeoRestore value,
) extends ServerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'createMode': 'GeoRestore',
    ...value.toMap(),
  };
}

final class const ServerArgsPropertiesUnionAsServerPropertiesForRestore(
  final ServerPropertiesForRestore value,
) extends ServerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'createMode': 'PointInTimeRestore',
    ...value.toMap(),
  };
}

final class const ServerArgsPropertiesUnionAsServerPropertiesForReplica(
  final ServerPropertiesForReplica value,
) extends ServerArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'createMode': 'Replica', ...value.toMap()};
}
