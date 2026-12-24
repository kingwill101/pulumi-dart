// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpringCloudGatewayRouteConfigRoute({
  /// Specifies the classification tags which will be applied to methods in the generated OpenAPI documentation.
  final pulumi.Input<List<String>?>? classificationTags,

  /// Specifies the description which will be applied to methods in the generated OpenAPI documentation.
  final pulumi.Input<String?>? description,

  /// Specifies a list of filters which are used to modify the request before sending it to the target endpoint, or the received response.
  final pulumi.Input<List<String>?>? filters,

  /// Specifies the route processing order.
  required final pulumi.Input<int> order,

  /// Specifies a list of conditions to evaluate a route for each request. Each predicate may be evaluated against request headers and parameter values. All of the predicates associated with a route must evaluate to true for the route to be matched to the request.
  final pulumi.Input<List<String>?>? predicates,

  /// Should the sso validation be enabled?
  final pulumi.Input<bool?>? ssoValidationEnabled,

  /// Specifies the title which will be applied to methods in the generated OpenAPI documentation.
  final pulumi.Input<String?>? title,

  /// Should pass currently-authenticated user's identity token to application service?
  final pulumi.Input<bool?>? tokenRelay,

  /// Specifies the full uri which will override `appName`.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classificationTags': ?classificationTags,
      'description': ?description,
      'filters': ?filters,
      'order': order,
      'predicates': ?predicates,
      'ssoValidationEnabled': ?ssoValidationEnabled,
      'title': ?title,
      'tokenRelay': ?tokenRelay,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classificationTags: pulumi.decodeOptionalInput(
        map['classificationTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      order: pulumi.decodeInput(map['order'], pulumi.decodeInt),
      predicates: pulumi.decodeOptionalInput(
        map['predicates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ssoValidationEnabled: pulumi.decodeOptionalInput(
        map['ssoValidationEnabled'],
        pulumi.decodeBool,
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
