// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connect_get_security_profile_get_security_profile_args_doc}
/// Arguments for getSecurityProfile.
/// {@endtemplate}
/// {@macro pulumi_connect_get_security_profile_get_security_profile_args_doc}
class const GetSecurityProfileArgs({
  /// Reference to the hosting Amazon Connect Instance
  required final pulumi.Input<String> instanceId,

  /// Returns information on a specific Security Profile by name
  ///
  /// &gt; **NOTE:** `instanceId` and one of either `name` or `securityProfileId` is required.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Returns information on a specific Security Profile by Security Profile ID
  final pulumi.Input<String?>? securityProfileId,

  /// Map of tags to assign to the Security Profile.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceId': instanceId,
      'name': ?name,
      'region': ?region,
      'securityProfileId': ?securityProfileId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityProfileId: pulumi.decodeOptionalInput(
        map['securityProfileId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
