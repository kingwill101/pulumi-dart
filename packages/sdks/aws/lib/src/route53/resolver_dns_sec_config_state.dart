// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ResolverDnsSecConfig resources.
class const ResolverDnsSecConfigState({
  /// The ARN for a configuration for DNSSEC validation.
  final pulumi.Input<String?>? arn,

  /// Owner account ID of the VPC for a configuration for DNSSEC validation.
  final pulumi.Input<String?>? ownerId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the VPC that you're updating the DNSSEC validation status for.
  final pulumi.Input<String?>? resourceId,

  /// The validation status for a DNSSEC configuration. The status can be one of the following: `ENABLING`, `ENABLED`, `DISABLING` and `DISABLED`.
  final pulumi.Input<String?>? validationStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'ownerId': ?ownerId,
      'region': ?region,
      'resourceId': ?resourceId,
      'validationStatus': ?validationStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      validationStatus: pulumi.decodeOptionalInput(
        map['validationStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
