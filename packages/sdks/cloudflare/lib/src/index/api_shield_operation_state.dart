// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_shield_operation_features.dart';
import 'api_shield_operation_schemas.dart';

/// Input properties used for looking up and filtering ApiShieldOperation resources.
class const ApiShieldOperationState({
  /// The endpoint which can contain path parameter templates in curly braces, each will be replaced from left to right with {varN}, starting with {var1}, during insertion. This will further be Cloudflare-normalized upon insertion. See: https://developers.cloudflare.com/rules/normalization/how-it-works/.
  final pulumi.Input<String?>? endpoint,
  final pulumi.Input<ApiShieldOperationFeatures?>? features,

  /// RFC3986-compliant host.
  final pulumi.Input<String?>? host,
  final pulumi.Input<String?>? lastUpdated,

  /// The HTTP method used to access the endpoint.
  /// Available values: "GET", "POST", "HEAD", "OPTIONS", "PUT", "DELETE", "CONNECT", "PATCH", "TRACE".
  final pulumi.Input<String?>? method,

  /// UUID.
  final pulumi.Input<String?>? operationId,

  /// OpenAPI JSON schemas for an operation, including both user-uploaded and Cloudflare-learned schemas.
  final pulumi.Input<ApiShieldOperationSchemas?>? schemas,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': ?endpoint,
      'features':
          ?pulumi.Input.mapOptionalInputValue<
            ApiShieldOperationFeatures,
            Map<String, dynamic>
          >(features, (value) => value.toMap()),
      'host': ?host,
      'lastUpdated': ?lastUpdated,
      'method': ?method,
      'operationId': ?operationId,
      'schemas':
          ?pulumi.Input.mapOptionalInputValue<
            ApiShieldOperationSchemas,
            Map<String, dynamic>
          >(schemas, (value) => value.toMap()),
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      features: pulumi.decodeOptionalObjectInput(
        map['features'],
        ApiShieldOperationFeatures.fromMap,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      lastUpdated: pulumi.decodeOptionalInput(
        map['lastUpdated'],
        pulumi.decodeString,
      ),
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
      operationId: pulumi.decodeOptionalInput(
        map['operationId'],
        pulumi.decodeString,
      ),
      schemas: pulumi.decodeOptionalObjectInput(
        map['schemas'],
        ApiShieldOperationSchemas.fromMap,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
