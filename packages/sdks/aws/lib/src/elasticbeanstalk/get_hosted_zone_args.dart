// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_elasticbeanstalk_get_hosted_zone_get_hosted_zone_args_doc}
/// Arguments for getHostedZone.
/// {@endtemplate}
/// {@macro pulumi_elasticbeanstalk_get_hosted_zone_get_hosted_zone_args_doc}
class const GetHostedZoneArgs({
  /// Name of the Region whose hosted zone is desired. Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
