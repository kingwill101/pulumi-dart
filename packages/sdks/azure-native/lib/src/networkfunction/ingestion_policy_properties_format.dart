// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ingestion_sources_properties_format.dart';

/// Ingestion Policy properties.
class const IngestionPolicyPropertiesFormat({
  /// Ingestion Sources.
  final pulumi.Input<List<IngestionSourcesPropertiesFormat>?>? ingestionSources,

  /// The ingestion type.
  final pulumi.Input<dynamic>? ingestionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ingestionSources':
          ?pulumi.Input.mapOptionalInputValue<
            List<IngestionSourcesPropertiesFormat>,
            List<Map<String, dynamic>>
          >(
            ingestionSources,
            (value) =>
                pulumi.Input.encodeList<
                  IngestionSourcesPropertiesFormat,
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
          IngestionSourcesPropertiesFormat.fromMap,
        ),
      ),
      ingestionType: pulumi.decodeOptionalInput(
        map['ingestionType'],
        (value) => value,
      ),
    );
  }
}
