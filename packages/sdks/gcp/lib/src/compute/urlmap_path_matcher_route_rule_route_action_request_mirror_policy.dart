// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const URLMapPathMatcherRouteRuleRouteActionRequestMirrorPolicy({
  /// The full or partial URL to the BackendService resource being mirrored to.
  required final pulumi.Input<String> backendService,

  /// The percentage of requests to be mirrored to backendService.
  /// The value must be between 0.0 and 100.0 inclusive.
  final pulumi.Input<double?>? mirrorPercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendService': backendService,
      'mirrorPercent': ?mirrorPercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendService: pulumi.decodeInput(
        map['backendService'],
        pulumi.decodeString,
      ),
      mirrorPercent: pulumi.decodeOptionalInput(
        map['mirrorPercent'],
        pulumi.decodeNumber,
      ),
    );
  }
}
