// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RulesetRuleActionParametersServeStale({
  /// Whether Cloudflare should disable serving stale content while getting the latest content from the origin.
  final pulumi.Input<bool?>? disableStaleWhileUpdating,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableStaleWhileUpdating': ?disableStaleWhileUpdating,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableStaleWhileUpdating: pulumi.decodeOptionalInput(
        map['disableStaleWhileUpdating'],
        pulumi.decodeBool,
      ),
    );
  }
}
