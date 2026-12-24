// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionTrafficShapingConfig({
  /// Specifies the duration over which the API call quota limits are calculated.
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s".
  required final pulumi.Input<String> duration,

  /// Maximum number of api calls allowed.
  required final pulumi.Input<String> quotaLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'duration': duration, 'quotaLimit': quotaLimit};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      quotaLimit: pulumi.decodeInput(map['quotaLimit'], pulumi.decodeString),
    );
  }
}
