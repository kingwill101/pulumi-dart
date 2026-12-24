// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudfront_get_connection_group_get_connection_group_args_doc}
/// Arguments for getConnectionGroup.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_get_connection_group_get_connection_group_args_doc}
class const GetConnectionGroupArgs({
  /// Identifier for the connection group. For example: `EDFDVBD632BHDS5`. Exactly one of `id` or `routingEndpoint` must be specified.
  final pulumi.Input<String?>? id,

  /// Routing endpoint for the connection group. For example: `d111111abcdef8.cloudfront.net`. Exactly one of `id` or `routingEndpoint` must be specified.
  final pulumi.Input<String?>? routingEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'routingEndpoint': ?routingEndpoint};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      routingEndpoint: pulumi.decodeOptionalInput(
        map['routingEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
