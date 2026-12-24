// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_api_shield_schema_get_api_shield_schema_args_doc}
/// Arguments for getApiShieldSchema.
/// {@endtemplate}
/// {@macro pulumi_index_get_api_shield_schema_get_api_shield_schema_args_doc}
class const GetApiShieldSchemaArgs({
  /// Omit the source-files of schemas and only retrieve their meta-data.
  final pulumi.Input<bool?>? omitSource,
  required final pulumi.Input<String> schemaId,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'omitSource': ?omitSource,
      'schemaId': schemaId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      omitSource: pulumi.decodeOptionalInput(
        map['omitSource'],
        pulumi.decodeBool,
      ),
      schemaId: pulumi.decodeInput(map['schemaId'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
