// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'profiles_resource_association_timeouts.dart';

/// {@template pulumi_route53_profiles_resource_association_profiles_resource_association_args_doc}
/// The set of arguments for ProfilesResourceAssociation.
/// {@endtemplate}
/// {@macro pulumi_route53_profiles_resource_association_profiles_resource_association_args_doc}
class const ProfilesResourceAssociationArgs({
  /// Name of the Profile Resource Association.
  final pulumi.Input<String?>? name,

  /// ID of the profile associated with the VPC.
  required final pulumi.Input<String> profileId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Resource ID of the resource to be associated with the profile.
  required final pulumi.Input<String> resourceArn,

  /// Resource properties for the resource to be associated with the profile.
  final pulumi.Input<String?>? resourceProperties,
  final pulumi.Input<ProfilesResourceAssociationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'profileId': profileId,
      'region': ?region,
      'resourceArn': resourceArn,
      'resourceProperties': ?resourceProperties,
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
      profileId: pulumi.decodeInput(map['profileId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeInput(map['resourceArn'], pulumi.decodeString),
      resourceProperties: pulumi.decodeOptionalInput(
        map['resourceProperties'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ProfilesResourceAssociationTimeouts.fromMap,
      ),
    );
  }
}
