// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_service_reference.dart';
import 'mapper_dsl_connector_properties.dart';

/// Source connection details.
class const MapperConnection({
  /// List of name/value pairs for connection properties.
  final pulumi.Input<List<MapperDslConnectorProperties>?>?
  commonDslConnectorProperties,

  /// A boolean indicating whether linked service is of type inline dataset. Currently only inline datasets are supported.
  final pulumi.Input<bool?>? isInlineDataset,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReference?>? linkedService,

  /// Type of the linked service e.g.: AzureBlobFS.
  final pulumi.Input<String?>? linkedServiceType,

  /// Type of connection via linked service or dataset.
  required final pulumi.Input<dynamic> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commonDslConnectorProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<MapperDslConnectorProperties>,
            List<Map<String, dynamic>>
          >(
            commonDslConnectorProperties,
            (value) =>
                pulumi.Input.encodeList<
                  MapperDslConnectorProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isInlineDataset': ?isInlineDataset,
      'linkedService':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReference,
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
          MapperDslConnectorProperties.fromMap,
        ),
      ),
      isInlineDataset: pulumi.decodeOptionalInput(
        map['isInlineDataset'],
        pulumi.decodeBool,
      ),
      linkedService: pulumi.decodeOptionalObjectInput(
        map['linkedService'],
        LinkedServiceReference.fromMap,
      ),
      linkedServiceType: pulumi.decodeOptionalInput(
        map['linkedServiceType'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], (value) => value),
    );
  }
}
