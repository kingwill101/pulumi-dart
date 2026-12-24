// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_get_profiles_profile_get_profiles_profile_args_doc}
/// Arguments for getProfilesProfile.
/// {@endtemplate}
/// {@macro pulumi_route53_get_profiles_profile_get_profiles_profile_args_doc}
class const GetProfilesProfileArgs({
  /// ID of the Profile. One of `name` or `id` must be specified.
  final pulumi.Input<String?>? id,

  /// Name of the Profile. One of `name` or `id` must be specified.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'name': ?name, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
