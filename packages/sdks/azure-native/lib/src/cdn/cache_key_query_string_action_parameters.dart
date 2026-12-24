// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the parameters for the cache-key query string action.
class const CacheKeyQueryStringActionParameters({
  /// query parameters to include or exclude (comma separated).
  final pulumi.Input<String?>? queryParameters,

  /// Caching behavior for the requests
  required final pulumi.Input<dynamic> queryStringBehavior,

  /// Expected value is 'DeliveryRuleCacheKeyQueryStringBehaviorActionParameters'.
  required final pulumi.Input<String> typeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queryParameters': ?queryParameters,
      'queryStringBehavior': queryStringBehavior,
      'typeName': typeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queryParameters: pulumi.decodeOptionalInput(
        map['queryParameters'],
        pulumi.decodeString,
      ),
      queryStringBehavior: pulumi.decodeInput(
        map['queryStringBehavior'],
        (value) => value,
      ),
      typeName: pulumi.decodeInput(map['typeName'], pulumi.decodeString),
    );
  }
}
