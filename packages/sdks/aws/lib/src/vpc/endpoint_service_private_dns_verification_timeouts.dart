// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointServicePrivateDnsVerificationTimeouts({
  /// A string that can be [parsed as a duration](https://pkg.go.dev/time#ParseDuration) consisting of numbers and unit suffixes, such as "30s" or "2h45m". Valid time units are "s" (seconds), "m" (minutes), "h" (hours).
  final pulumi.Input<String?>? create,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'create': ?create};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      create: pulumi.decodeOptionalInput(map['create'], pulumi.decodeString),
    );
  }
}
