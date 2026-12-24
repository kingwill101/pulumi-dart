// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mapper_attribute_mappings.dart';
import 'mapper_connection_reference.dart';

/// Source and target table mapping details.
class const DataMapperMapping({
  /// This holds the user provided attribute mapping information.
  final pulumi.Input<MapperAttributeMappings?>? attributeMappingInfo,

  /// The connection reference for the source connection.
  final pulumi.Input<MapperConnectionReference?>? sourceConnectionReference,

  /// This holds the source denormalization information used while joining multiple sources.
  final pulumi.Input<dynamic>? sourceDenormalizeInfo,

  /// Name of the source table
  final pulumi.Input<String?>? sourceEntityName,

  /// Name of the target table
  final pulumi.Input<String?>? targetEntityName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeMappingInfo':
          ?pulumi.Input.mapOptionalInputValue<
            MapperAttributeMappings,
            Map<String, dynamic>
          >(attributeMappingInfo, (value) => value.toMap()),
      'sourceConnectionReference':
          ?pulumi.Input.mapOptionalInputValue<
            MapperConnectionReference,
            Map<String, dynamic>
          >(sourceConnectionReference, (value) => value.toMap()),
      'sourceDenormalizeInfo': ?sourceDenormalizeInfo,
      'sourceEntityName': ?sourceEntityName,
      'targetEntityName': ?targetEntityName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeMappingInfo: pulumi.decodeOptionalObjectInput(
        map['attributeMappingInfo'],
        MapperAttributeMappings.fromMap,
      ),
      sourceConnectionReference: pulumi.decodeOptionalObjectInput(
        map['sourceConnectionReference'],
        MapperConnectionReference.fromMap,
      ),
      sourceDenormalizeInfo: pulumi.decodeOptionalInput(
        map['sourceDenormalizeInfo'],
        (value) => value,
      ),
      sourceEntityName: pulumi.decodeOptionalInput(
        map['sourceEntityName'],
        pulumi.decodeString,
      ),
      targetEntityName: pulumi.decodeOptionalInput(
        map['targetEntityName'],
        pulumi.decodeString,
      ),
    );
  }
}
