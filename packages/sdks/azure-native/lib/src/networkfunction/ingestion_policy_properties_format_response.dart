// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ingestion_sources_properties_format_response.dart';

/// Ingestion Policy properties.
class const IngestionPolicyPropertiesFormatResponse({
  /// Ingestion Sources.
  final pulumi.Input<List<IngestionSourcesPropertiesFormatResponse>?>?
  ingestionSources,

  /// The ingestion type.
  final pulumi.Input<String?>? ingestionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ingestionSources':
          ?pulumi.Input.mapOptionalInputValue<
            List<IngestionSourcesPropertiesFormatResponse>,
            List<Map<String, dynamic>>
          >(
            ingestionSources,
            (value) =>
                pulumi.Input.encodeList<
                  IngestionSourcesPropertiesFormatResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ingestionType': ?ingestionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ingestionSources: pulumi.decodeOptionalInput(
        map['ingestionSources'],
        (value) => pulumi.decodeObjectList(
          value,
          IngestionSourcesPropertiesFormatResponse.fromMap,
        ),
      ),
      ingestionType: pulumi.decodeOptionalInput(
        map['ingestionType'],
        pulumi.decodeString,
      ),
    );
  }
}
