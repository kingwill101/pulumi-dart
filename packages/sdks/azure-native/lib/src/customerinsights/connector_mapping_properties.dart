// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_mapping_availability.dart';
import 'connector_mapping_complete_operation.dart';
import 'connector_mapping_error_management.dart';
import 'connector_mapping_format.dart';
import 'connector_mapping_structure.dart';

/// The connector mapping properties.
class const ConnectorMappingProperties({
  /// The availability of mapping property.
  required final pulumi.Input<ConnectorMappingAvailability> availability,

  /// The operation after import is done.
  required final pulumi.Input<ConnectorMappingCompleteOperation>
  completeOperation,

  /// The error management setting for the mapping.
  required final pulumi.Input<ConnectorMappingErrorManagement> errorManagement,

  /// The file filter for the mapping.
  final pulumi.Input<String?>? fileFilter,

  /// The folder path for the mapping.
  final pulumi.Input<String?>? folderPath,

  /// The format of mapping property.
  required final pulumi.Input<ConnectorMappingFormat> format,

  /// If the file contains a header or not.
  final pulumi.Input<bool?>? hasHeader,

  /// Ingestion mapping information at property level.
  required final pulumi.Input<List<ConnectorMappingStructure>> structure,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availability':
          pulumi.Input.mapInputValue<
            ConnectorMappingAvailability,
            Map<String, dynamic>
          >(availability, (value) => value.toMap()),
      'completeOperation':
          pulumi.Input.mapInputValue<
            ConnectorMappingCompleteOperation,
            Map<String, dynamic>
          >(completeOperation, (value) => value.toMap()),
      'errorManagement':
          pulumi.Input.mapInputValue<
            ConnectorMappingErrorManagement,
            Map<String, dynamic>
          >(errorManagement, (value) => value.toMap()),
      'fileFilter': ?fileFilter,
      'folderPath': ?folderPath,
      'format':
          pulumi.Input.mapInputValue<
            ConnectorMappingFormat,
            Map<String, dynamic>
          >(format, (value) => value.toMap()),
      'hasHeader': ?hasHeader,
      'structure':
          pulumi.Input.mapInputValue<
            List<ConnectorMappingStructure>,
            List<Map<String, dynamic>>
          >(
            structure,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectorMappingStructure,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availability: pulumi.decodeObjectInput(
        map['availability'],
        ConnectorMappingAvailability.fromMap,
      ),
      completeOperation: pulumi.decodeObjectInput(
        map['completeOperation'],
        ConnectorMappingCompleteOperation.fromMap,
      ),
      errorManagement: pulumi.decodeObjectInput(
        map['errorManagement'],
        ConnectorMappingErrorManagement.fromMap,
      ),
      fileFilter: pulumi.decodeOptionalInput(
        map['fileFilter'],
        pulumi.decodeString,
      ),
      folderPath: pulumi.decodeOptionalInput(
        map['folderPath'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeObjectInput(
        map['format'],
        ConnectorMappingFormat.fromMap,
      ),
      hasHeader: pulumi.decodeOptionalInput(
        map['hasHeader'],
        pulumi.decodeBool,
      ),
      structure: pulumi.decodeInput(
        map['structure'],
        (value) =>
            pulumi.decodeObjectList(value, ConnectorMappingStructure.fromMap),
      ),
    );
  }
}
