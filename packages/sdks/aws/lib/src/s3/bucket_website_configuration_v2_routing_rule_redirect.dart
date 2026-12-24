// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketWebsiteConfigurationV2RoutingRuleRedirect({
  /// Host name to use in the redirect request.
  final pulumi.Input<String?>? hostName,

  /// HTTP redirect code to use on the response.
  final pulumi.Input<String?>? httpRedirectCode,

  /// Protocol to use when redirecting requests. The default is the protocol that is used in the original request. Valid values: `http`, `https`.
  final pulumi.Input<String?>? protocol,

  /// Object key prefix to use in the redirect request. For example, to redirect requests for all pages with prefix `docs/` (objects in the `docs/` folder) to `documents/`, you can set a `condition` block with `keyPrefixEquals` set to `docs/` and in the `redirect` set `replaceKeyPrefixWith` to `/documents`.
  final pulumi.Input<String?>? replaceKeyPrefixWith,

  /// Specific object key to use in the redirect request. For example, redirect request to `error.html`.
  final pulumi.Input<String?>? replaceKeyWith,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostName': ?hostName,
      'httpRedirectCode': ?httpRedirectCode,
      'protocol': ?protocol,
      'replaceKeyPrefixWith': ?replaceKeyPrefixWith,
      'replaceKeyWith': ?replaceKeyWith,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
      httpRedirectCode: pulumi.decodeOptionalInput(
        map['httpRedirectCode'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      replaceKeyPrefixWith: pulumi.decodeOptionalInput(
        map['replaceKeyPrefixWith'],
        pulumi.decodeString,
      ),
      replaceKeyWith: pulumi.decodeOptionalInput(
        map['replaceKeyWith'],
        pulumi.decodeString,
      ),
    );
  }
}
