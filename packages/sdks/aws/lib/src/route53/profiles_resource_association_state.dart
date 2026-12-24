// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'profiles_resource_association_timeouts.dart';

/// Input properties used for looking up and filtering ProfilesResourceAssociation resources.
class const ProfilesResourceAssociationState({
  /// Name of the Profile Resource Association.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? ownerId,

  /// ID of the profile associated with the VPC.
  final pulumi.Input<String?>? profileId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Resource ID of the resource to be associated with the profile.
  final pulumi.Input<String?>? resourceArn,

  /// Resource properties for the resource to be associated with the profile.
  final pulumi.Input<String?>? resourceProperties,

  /// Type of resource associated with the profile.
  final pulumi.Input<String?>? resourceType,

  /// Status of the Profile Association. Valid values [AWS docs](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53profiles_Profile.html)
  final pulumi.Input<String?>? status,

  /// Status message of the Profile Resource Association.
  final pulumi.Input<String?>? statusMessage,
  final pulumi.Input<ProfilesResourceAssociationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'ownerId': ?ownerId,
      'profileId': ?profileId,
      'region': ?region,
      'resourceArn': ?resourceArn,
      'resourceProperties': ?resourceProperties,
      'resourceType': ?resourceType,
      'status': ?status,
      'statusMessage': ?statusMessage,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ProfilesResourceAssociationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      profileId: pulumi.decodeOptionalInput(
        map['profileId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
      resourceProperties: pulumi.decodeOptionalInput(
        map['resourceProperties'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptionalInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ProfilesResourceAssociationTimeouts.fromMap,
      ),
    );
  }
}
