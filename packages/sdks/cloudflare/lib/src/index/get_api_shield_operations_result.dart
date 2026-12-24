// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_shield_operations_result_features.dart';

class const GetApiShieldOperationsResult({
  /// The endpoint which can contain path parameter templates in curly braces, each will be replaced from left to right with {varN}, starting with {var1}, during insertion. This will further be Cloudflare-normalized upon insertion. See: https://developers.cloudflare.com/rules/normalization/how-it-works/.
  required final pulumi.Input<String> endpoint,
  required final pulumi.Input<GetApiShieldOperationsResultFeatures> features,

  /// RFC3986-compliant host.
  required final pulumi.Input<String> host,

  /// UUID.
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> lastUpdated,

  /// The HTTP method used to access the endpoint.
  /// Available values: "GET", "POST", "HEAD", "OPTIONS", "PUT", "DELETE", "CONNECT", "PATCH", "TRACE".
  required final pulumi.Input<String> method,

  /// UUID.
  required final pulumi.Input<String> operationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': endpoint,
      'features':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationsResultFeatures,
            Map<String, dynamic>
          >(features, (value) => value.toMap()),
      'host': host,
      'id': id,
      'lastUpdated': lastUpdated,
      'method': method,
      'operationId': operationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      features: pulumi.decodeObjectInput(
        map['features'],
        GetApiShieldOperationsResultFeatures.fromMap,
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      lastUpdated: pulumi.decodeInput(map['lastUpdated'], pulumi.decodeString),
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
      operationId: pulumi.decodeInput(map['operationId'], pulumi.decodeString),
    );
  }
}
