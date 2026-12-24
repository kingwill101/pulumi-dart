// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_workers_route_workers_route_args_doc}
/// The set of arguments for WorkersRoute.
/// {@endtemplate}
/// {@macro pulumi_index_workers_route_workers_route_args_doc}
class const WorkersRouteArgs({
  /// Pattern to match incoming requests against. [Learn more](https://developers.cloudflare.com/workers/configuration/routing/routes/#matching-behavior).
  required final pulumi.Input<String> pattern,

  /// Name of the script to run if the route matches.
  final pulumi.Input<String?>? script,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pattern': pattern,
      'script': ?script,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pattern: pulumi.decodeInput(map['pattern'], pulumi.decodeString),
      script: pulumi.decodeOptionalInput(map['script'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
