// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRulesetRuleActionParametersServeStale({
  /// Whether Cloudflare should disable serving stale content while getting the latest content from the origin.
  required final pulumi.Input<bool> disableStaleWhileUpdating,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableStaleWhileUpdating': disableStaleWhileUpdating,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableStaleWhileUpdating: pulumi.decodeInput(
        map['disableStaleWhileUpdating'],
        pulumi.decodeBool,
      ),
    );
  }
}
