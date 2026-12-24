// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mapper_attribute_mappings_response.dart';
import 'mapper_connection_reference_response.dart';

/// Source and target table mapping details.
class const DataMapperMappingResponse({
  /// This holds the user provided attribute mapping information.
  final pulumi.Input<MapperAttributeMappingsResponse?>? attributeMappingInfo,

  /// The connection reference for the source connection.
  final pulumi.Input<MapperConnectionReferenceResponse?>?
  sourceConnectionReference,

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
            MapperAttributeMappingsResponse,
            Map<String, dynamic>
          >(attributeMappingInfo, (value) => value.toMap()),
      'sourceConnectionReference':
          ?pulumi.Input.mapOptionalInputValue<
            MapperConnectionReferenceResponse,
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
        MapperAttributeMappingsResponse.fromMap,
      ),
      sourceConnectionReference: pulumi.decodeOptionalObjectInput(
        map['sourceConnectionReference'],
        MapperConnectionReferenceResponse.fromMap,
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
