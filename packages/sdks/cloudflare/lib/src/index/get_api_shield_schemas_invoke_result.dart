// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_shield_schemas_result.dart';

/// Result data returned by getApiShieldSchemas.
class const GetApiShieldSchemasInvokeResult({
  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Omit the source-files of schemas and only retrieve their meta-data.
  final bool? omitSource,

  /// The items returned by the data source
  final List<GetApiShieldSchemasResult>? results,

  /// Flag whether schema is enabled for validation.
  final bool? validationEnabled,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxItems': ?maxItems,
      'omitSource': ?omitSource,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApiShieldSchemasResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'validationEnabled': ?validationEnabled,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      omitSource: pulumi.decodeOptional(map['omitSource'], pulumi.decodeBool),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetApiShieldSchemasResult.fromMap),
      ),
      validationEnabled: pulumi.decodeOptional(
        map['validationEnabled'],
        pulumi.decodeBool,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
