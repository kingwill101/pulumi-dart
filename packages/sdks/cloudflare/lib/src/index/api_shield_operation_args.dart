// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_api_shield_operation_api_shield_operation_args_doc}
/// The set of arguments for ApiShieldOperation.
/// {@endtemplate}
/// {@macro pulumi_index_api_shield_operation_api_shield_operation_args_doc}
class const ApiShieldOperationArgs({
  /// The endpoint which can contain path parameter templates in curly braces, each will be replaced from left to right with {varN}, starting with {var1}, during insertion. This will further be Cloudflare-normalized upon insertion. See: https://developers.cloudflare.com/rules/normalization/how-it-works/.
  required final pulumi.Input<String> endpoint,

  /// RFC3986-compliant host.
  required final pulumi.Input<String> host,

  /// The HTTP method used to access the endpoint.
  /// Available values: "GET", "POST", "HEAD", "OPTIONS", "PUT", "DELETE", "CONNECT", "PATCH", "TRACE".
  required final pulumi.Input<String> method,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': endpoint,
      'host': host,
      'method': method,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
