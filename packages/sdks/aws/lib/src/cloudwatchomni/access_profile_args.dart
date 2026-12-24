// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_profile_timeouts.dart';

/// {@template pulumi_cloudwatchomni_access_profile_access_profile_args_doc}
/// The set of arguments for AccessProfile.
/// {@endtemplate}
/// {@macro pulumi_cloudwatchomni_access_profile_access_profile_args_doc}
class const AccessProfileArgs({
  /// Description of the access profile.
  final pulumi.Input<String?>? description,

  /// Name of the access profile.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the space that contains the access profile.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> spaceId,
  final pulumi.Input<AccessProfileTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'region': ?region,
      'spaceId': spaceId,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AccessProfileTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      spaceId: pulumi.decodeInput(map['spaceId'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AccessProfileTimeouts.fromMap,
      ),
    );
  }
}
