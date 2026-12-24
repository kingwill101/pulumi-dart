// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_service_reference_response.dart';
import 'mapper_dsl_connector_properties_response.dart';

/// Source connection details.
class const MapperConnectionResponse({
  /// List of name/value pairs for connection properties.
  final pulumi.Input<List<MapperDslConnectorPropertiesResponse>?>?
  commonDslConnectorProperties,

  /// A boolean indicating whether linked service is of type inline dataset. Currently only inline datasets are supported.
  final pulumi.Input<bool?>? isInlineDataset,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReferenceResponse?>? linkedService,

  /// Type of the linked service e.g.: AzureBlobFS.
  final pulumi.Input<String?>? linkedServiceType,

  /// Type of connection via linked service or dataset.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commonDslConnectorProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<MapperDslConnectorPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            commonDslConnectorProperties,
            (value) =>
                pulumi.Input.encodeList<
                  MapperDslConnectorPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isInlineDataset': ?isInlineDataset,
      'linkedService':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(linkedService, (value) => value.toMap()),
      'linkedServiceType': ?linkedServiceType,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commonDslConnectorProperties: pulumi.decodeOptionalInput(
        map['commonDslConnectorProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          MapperDslConnectorPropertiesResponse.fromMap,
        ),
      ),
      isInlineDataset: pulumi.decodeOptionalInput(
        map['isInlineDataset'],
        pulumi.decodeBool,
      ),
      linkedService: pulumi.decodeOptionalObjectInput(
        map['linkedService'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      linkedServiceType: pulumi.decodeOptionalInput(
        map['linkedServiceType'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
