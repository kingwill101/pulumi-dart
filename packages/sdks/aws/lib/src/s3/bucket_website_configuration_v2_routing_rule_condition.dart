// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketWebsiteConfigurationV2RoutingRuleCondition({
  /// HTTP error code when the redirect is applied. If specified with `keyPrefixEquals`, then both must be true for the redirect to be applied.
  final pulumi.Input<String?>? httpErrorCodeReturnedEquals,

  /// Object key name prefix when the redirect is applied. If specified with `httpErrorCodeReturnedEquals`, then both must be true for the redirect to be applied.
  final pulumi.Input<String?>? keyPrefixEquals,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpErrorCodeReturnedEquals': ?httpErrorCodeReturnedEquals,
      'keyPrefixEquals': ?keyPrefixEquals,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpErrorCodeReturnedEquals: pulumi.decodeOptionalInput(
        map['httpErrorCodeReturnedEquals'],
        pulumi.decodeString,
      ),
      keyPrefixEquals: pulumi.decodeOptionalInput(
        map['keyPrefixEquals'],
        pulumi.decodeString,
      ),
    );
  }
}
