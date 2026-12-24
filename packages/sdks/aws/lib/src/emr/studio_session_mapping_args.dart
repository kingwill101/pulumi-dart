// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_emr_studio_session_mapping_studio_session_mapping_args_doc}
/// The set of arguments for StudioSessionMapping.
/// {@endtemplate}
/// {@macro pulumi_emr_studio_session_mapping_studio_session_mapping_args_doc}
class const StudioSessionMappingArgs({
  /// The globally unique identifier (GUID) of the user or group from the Amazon Web Services SSO Identity Store.
  final pulumi.Input<String?>? identityId,

  /// The name of the user or group from the Amazon Web Services SSO Identity Store.
  final pulumi.Input<String?>? identityName,

  /// Specifies whether the identity to map to the Amazon EMR Studio is a `USER` or a `GROUP`.
  required final pulumi.Input<String> identityType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN for the session policy that will be applied to the user or group. You should specify the ARN for the session policy that you want to apply, not the ARN of your user role.
  required final pulumi.Input<String> sessionPolicyArn,

  /// The ID of the Amazon EMR Studio to which the user or group will be mapped.
  required final pulumi.Input<String> studioId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityId': ?identityId,
      'identityName': ?identityName,
      'identityType': identityType,
      'region': ?region,
      'sessionPolicyArn': sessionPolicyArn,
      'studioId': studioId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityId: pulumi.decodeOptionalInput(
        map['identityId'],
        pulumi.decodeString,
      ),
      identityName: pulumi.decodeOptionalInput(
        map['identityName'],
        pulumi.decodeString,
      ),
      identityType: pulumi.decodeInput(
        map['identityType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sessionPolicyArn: pulumi.decodeInput(
        map['sessionPolicyArn'],
        pulumi.decodeString,
      ),
      studioId: pulumi.decodeInput(map['studioId'], pulumi.decodeString),
    );
  }
}
