// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// API route config of the Spring Cloud Gateway
class const GatewayApiRouteResponse({
  /// A description, will be applied to methods in the generated OpenAPI documentation.
  final pulumi.Input<String?>? description,

  /// To modify the request before sending it to the target endpoint, or the received response.
  final pulumi.Input<List<String>?>? filters,

  /// Route processing order.
  final pulumi.Input<int?>? order,

  /// A number of conditions to evaluate a route for each request. Each predicate may be evaluated against request headers and parameter values. All of the predicates associated with a route must evaluate to true for the route to be matched to the request.
  final pulumi.Input<List<String>?>? predicates,

  /// Enable sso validation.
  final pulumi.Input<bool?>? ssoEnabled,

  /// Classification tags, will be applied to methods in the generated OpenAPI documentation.
  final pulumi.Input<List<String>?>? tags,

  /// A title, will be applied to methods in the generated OpenAPI documentation.
  final pulumi.Input<String?>? title,

  /// Pass currently-authenticated user's identity token to application service, default is 'false'
  final pulumi.Input<bool?>? tokenRelay,

  /// Full uri, will override `appName`.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'filters': ?filters,
      'order': ?order,
      'predicates': ?predicates,
      'ssoEnabled': ?ssoEnabled,
      'tags': ?tags,
      'title': ?title,
      'tokenRelay': ?tokenRelay,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeInt),
      predicates: pulumi.decodeOptionalInput(
        map['predicates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ssoEnabled: pulumi.decodeOptionalInput(
        map['ssoEnabled'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
      tokenRelay: pulumi.decodeOptionalInput(
        map['tokenRelay'],
        pulumi.decodeBool,
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
