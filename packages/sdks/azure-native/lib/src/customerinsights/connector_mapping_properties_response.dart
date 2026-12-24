// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_mapping_availability_response.dart';
import 'connector_mapping_complete_operation_response.dart';
import 'connector_mapping_error_management_response.dart';
import 'connector_mapping_format_response.dart';
import 'connector_mapping_structure_response.dart';

/// The connector mapping properties.
class const ConnectorMappingPropertiesResponse({
  /// The availability of mapping property.
  required final pulumi.Input<ConnectorMappingAvailabilityResponse>
  availability,

  /// The operation after import is done.
  required final pulumi.Input<ConnectorMappingCompleteOperationResponse>
  completeOperation,

  /// The error management setting for the mapping.
  required final pulumi.Input<ConnectorMappingErrorManagementResponse>
  errorManagement,

  /// The file filter for the mapping.
  final pulumi.Input<String?>? fileFilter,

  /// The folder path for the mapping.
  final pulumi.Input<String?>? folderPath,

  /// The format of mapping property.
  required final pulumi.Input<ConnectorMappingFormatResponse> format,

  /// If the file contains a header or not.
  final pulumi.Input<bool?>? hasHeader,

  /// Ingestion mapping information at property level.
  required final pulumi.Input<List<ConnectorMappingStructureResponse>>
  structure,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availability':
          pulumi.Input.mapInputValue<
            ConnectorMappingAvailabilityResponse,
            Map<String, dynamic>
          >(availability, (value) => value.toMap()),
      'completeOperation':
          pulumi.Input.mapInputValue<
            ConnectorMappingCompleteOperationResponse,
            Map<String, dynamic>
          >(completeOperation, (value) => value.toMap()),
      'errorManagement':
          pulumi.Input.mapInputValue<
            ConnectorMappingErrorManagementResponse,
            Map<String, dynamic>
          >(errorManagement, (value) => value.toMap()),
      'fileFilter': ?fileFilter,
      'folderPath': ?folderPath,
      'format':
          pulumi.Input.mapInputValue<
            ConnectorMappingFormatResponse,
            Map<String, dynamic>
          >(format, (value) => value.toMap()),
      'hasHeader': ?hasHeader,
      'structure':
          pulumi.Input.mapInputValue<
            List<ConnectorMappingStructureResponse>,
            List<Map<String, dynamic>>
          >(
            structure,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectorMappingStructureResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availability: pulumi.decodeObjectInput(
        map['availability'],
        ConnectorMappingAvailabilityResponse.fromMap,
      ),
      completeOperation: pulumi.decodeObjectInput(
        map['completeOperation'],
        ConnectorMappingCompleteOperationResponse.fromMap,
      ),
      errorManagement: pulumi.decodeObjectInput(
        map['errorManagement'],
        ConnectorMappingErrorManagementResponse.fromMap,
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
        ConnectorMappingFormatResponse.fromMap,
      ),
      hasHeader: pulumi.decodeOptionalInput(
        map['hasHeader'],
        pulumi.decodeBool,
      ),
      structure: pulumi.decodeInput(
        map['structure'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectorMappingStructureResponse.fromMap,
        ),
      ),
    );
  }
}
