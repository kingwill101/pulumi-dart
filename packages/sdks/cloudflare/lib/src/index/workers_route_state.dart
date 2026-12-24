// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering WorkersRoute resources.
class const WorkersRouteState({
  /// Pattern to match incoming requests against. [Learn more](https://developers.cloudflare.com/workers/configuration/routing/routes/#matching-behavior).
  final pulumi.Input<String?>? pattern,

  /// Name of the script to run if the route matches.
  final pulumi.Input<String?>? script,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pattern': ?pattern,
      'script': ?script,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pattern: pulumi.decodeOptionalInput(map['pattern'], pulumi.decodeString),
      script: pulumi.decodeOptionalInput(map['script'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
