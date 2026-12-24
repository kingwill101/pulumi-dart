// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the parameters for the cache expiration action.
class const CacheExpirationActionParametersResponse({
  /// Caching behavior for the requests
  required final pulumi.Input<String> cacheBehavior,

  /// The duration for which the content needs to be cached. Allowed format is [d.]hh:mm:ss
  final pulumi.Input<String?>? cacheDuration,

  /// The level at which the content needs to be cached.
  required final pulumi.Input<String> cacheType,

  /// Expected value is 'DeliveryRuleCacheExpirationActionParameters'.
  required final pulumi.Input<String> typeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheBehavior': cacheBehavior,
      'cacheDuration': ?cacheDuration,
      'cacheType': cacheType,
      'typeName': typeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheBehavior: pulumi.decodeInput(
        map['cacheBehavior'],
        pulumi.decodeString,
      ),
      cacheDuration: pulumi.decodeOptionalInput(
        map['cacheDuration'],
        pulumi.decodeString,
      ),
      cacheType: pulumi.decodeInput(map['cacheType'], pulumi.decodeString),
      typeName: pulumi.decodeInput(map['typeName'], pulumi.decodeString),
    );
  }
}
