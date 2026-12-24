// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_shield_operation_features.dart';
import 'get_api_shield_operation_filter.dart';
import 'get_api_shield_operation_schemas.dart';

/// Result data returned by getApiShieldOperation.
class const GetApiShieldOperationResult({
  /// The endpoint which can contain path parameter templates in curly braces, each will be replaced from left to right with {varN}, starting with {var1}, during insertion. This will further be Cloudflare-normalized upon insertion. See: https://developers.cloudflare.com/rules/normalization/how-it-works/.
  final String? endpoint,

  /// Add feature(s) to the results. The feature name that is given here corresponds to the resulting feature object. Have a look at the top-level object description for more details on the specific meaning.
  final List<String>? feature,
  final GetApiShieldOperationFeatures? features,
  final GetApiShieldOperationFilter? filter,

  /// RFC3986-compliant host.
  final String? host,

  /// UUID.
  final String? id,
  final String? lastUpdated,

  /// The HTTP method used to access the endpoint.
  /// Available values: "GET", "POST", "HEAD", "OPTIONS", "PUT", "DELETE", "CONNECT", "PATCH", "TRACE".
  final String? method,

  /// UUID.
  final String? operationId,

  /// OpenAPI JSON schemas for an operation, including both user-uploaded and Cloudflare-learned schemas.
  final GetApiShieldOperationSchemas? schemas,

  /// When true, includes OpenAPI schemas (both uploaded and learned) for the operation in the response. Due to the conversion overhead, this parameter is only supported on single-operation retrieval.
  final bool? withSchemas,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': ?endpoint,
      'feature': ?feature,
      'features': ?features?.toMap(),
      'filter': ?filter?.toMap(),
      'host': ?host,
      'id': ?id,
      'lastUpdated': ?lastUpdated,
      'method': ?method,
      'operationId': ?operationId,
      'schemas': ?schemas?.toMap(),
      'withSchemas': ?withSchemas,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      feature: pulumi.decodeOptional(
        map['feature'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      features: pulumi.decodeNullableObject(
        map['features'],
        GetApiShieldOperationFeatures.fromMap,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetApiShieldOperationFilter.fromMap,
      ),
      host: pulumi.decodeOptional(map['host'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastUpdated: pulumi.decodeOptional(
        map['lastUpdated'],
        pulumi.decodeString,
      ),
      method: pulumi.decodeOptional(map['method'], pulumi.decodeString),
      operationId: pulumi.decodeOptional(
        map['operationId'],
        pulumi.decodeString,
      ),
      schemas: pulumi.decodeNullableObject(
        map['schemas'],
        GetApiShieldOperationSchemas.fromMap,
      ),
      withSchemas: pulumi.decodeOptional(map['withSchemas'], pulumi.decodeBool),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
