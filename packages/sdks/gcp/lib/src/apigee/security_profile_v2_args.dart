// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_profile_v2_profile_assessment_config.dart';

/// {@template pulumi_apigee_security_profile_v2_security_profile_v2_args_doc}
/// The set of arguments for SecurityProfileV2.
/// {@endtemplate}
/// {@macro pulumi_apigee_security_profile_v2_security_profile_v2_args_doc}
class const SecurityProfileV2Args({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Description of the security profile.
  final pulumi.Input<String?>? description,

  /// The Apigee Organization associated with the Apigee Security Profile V2,
  /// in the format `organizations/{{org_name}}`.
  required final pulumi.Input<String> orgId,

  /// A map of the assessment name and the assessment config.
  /// Structure is documented below.
  required final pulumi.Input<List<SecurityProfileV2ProfileAssessmentConfig>>
  profileAssessmentConfigs,

  /// Resource ID of the security profile.
  required final pulumi.Input<String> profileId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'orgId': orgId,
      'profileAssessmentConfigs':
          pulumi.Input.mapInputValue<
            List<SecurityProfileV2ProfileAssessmentConfig>,
            List<Map<String, dynamic>>
          >(
            profileAssessmentConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityProfileV2ProfileAssessmentConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'profileId': profileId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      orgId: pulumi.decodeInput(map['orgId'], pulumi.decodeString),
      profileAssessmentConfigs: pulumi.decodeInput(
        map['profileAssessmentConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityProfileV2ProfileAssessmentConfig.fromMap,
        ),
      ),
      profileId: pulumi.decodeInput(map['profileId'], pulumi.decodeString),
    );
  }
}
