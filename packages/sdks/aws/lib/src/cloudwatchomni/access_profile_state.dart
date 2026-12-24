// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_profile_timeouts.dart';

/// Input properties used for looking up and filtering AccessProfile resources.
class const AccessProfileState({
  /// ARN of the access profile.
  final pulumi.Input<String?>? arn,

  /// Whether the calling principal can assume the access profile. Valid values: `ALLOWED`, `DENIED`.
  final pulumi.Input<String?>? assumeStatus,

  /// Description of the access profile.
  final pulumi.Input<String?>? description,

  /// Name of the access profile.
  final pulumi.Input<String?>? name,

  /// Unique identifier of the access profile.
  final pulumi.Input<String?>? profileId,

  /// Who manages the access profile. Valid values: `CUSTOMER_MANAGED`, `SERVICE_MANAGED`.
  final pulumi.Input<String?>? profileType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the space that contains the access profile.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? spaceId,
  final pulumi.Input<AccessProfileTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'assumeStatus': ?assumeStatus,
      'description': ?description,
      'name': ?name,
      'profileId': ?profileId,
      'profileType': ?profileType,
      'region': ?region,
      'spaceId': ?spaceId,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AccessProfileTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      assumeStatus: pulumi.decodeOptionalInput(
        map['assumeStatus'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      profileId: pulumi.decodeOptionalInput(
        map['profileId'],
        pulumi.decodeString,
      ),
      profileType: pulumi.decodeOptionalInput(
        map['profileType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      spaceId: pulumi.decodeOptionalInput(map['spaceId'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AccessProfileTimeouts.fromMap,
      ),
    );
  }
}
