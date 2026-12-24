// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionOrderedCacheBehaviorForwardedValuesCookies({
  /// Whether you want CloudFront to forward cookies to the origin that is associated with this cache behavior. You can specify `all`, `none` or `whitelist`. If `whitelist`, you must include the subsequent `whitelistedNames`.
  required final pulumi.Input<String> forward,

  /// If you have specified `whitelist` to `forward`, the whitelisted cookies that you want CloudFront to forward to your origin.
  final pulumi.Input<List<String>?>? whitelistedNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forward': forward,
      'whitelistedNames': ?whitelistedNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forward: pulumi.decodeInput(map['forward'], pulumi.decodeString),
      whitelistedNames: pulumi.decodeOptionalInput(
        map['whitelistedNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
