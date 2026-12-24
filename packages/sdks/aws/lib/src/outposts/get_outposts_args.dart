// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_outposts_get_outposts_get_outposts_args_doc}
/// Arguments for getOutposts.
/// {@endtemplate}
/// {@macro pulumi_outposts_get_outposts_get_outposts_args_doc}
class const GetOutpostsArgs({
  /// Availability Zone name.
  final pulumi.Input<String?>? availabilityZone,

  /// Availability Zone identifier.
  final pulumi.Input<String?>? availabilityZoneId,

  /// AWS Account identifier of the Outpost owner.
  final pulumi.Input<String?>? ownerId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Site identifier.
  final pulumi.Input<String?>? siteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': ?availabilityZone,
      'availabilityZoneId': ?availabilityZoneId,
      'ownerId': ?ownerId,
      'region': ?region,
      'siteId': ?siteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availabilityZoneId: pulumi.decodeOptionalInput(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      siteId: pulumi.decodeOptionalInput(map['siteId'], pulumi.decodeString),
    );
  }
}
