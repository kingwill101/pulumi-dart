// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// FHIR Service data mapping configuration for Analytics Connector.
class const AnalyticsConnectorFhirToParquetMappingResponse({
  /// Artifact reference for extension schema.
  final pulumi.Input<String?>? extensionSchemaReference,

  /// Artifact reference for filter configurations.
  final pulumi.Input<String?>? filterConfigurationReference,

  /// Type of data mapping.
  /// Expected value is 'fhirToParquet'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extensionSchemaReference': ?extensionSchemaReference,
      'filterConfigurationReference': ?filterConfigurationReference,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extensionSchemaReference: pulumi.decodeOptionalInput(
        map['extensionSchemaReference'],
        pulumi.decodeString,
      ),
      filterConfigurationReference: pulumi.decodeOptionalInput(
        map['filterConfigurationReference'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
