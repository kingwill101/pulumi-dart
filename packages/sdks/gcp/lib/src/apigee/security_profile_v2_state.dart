// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_profile_v2_profile_assessment_config.dart';

/// Input properties used for looking up and filtering SecurityProfileV2 resources.
class const SecurityProfileV2State({
  /// The timestamp at which this profile was created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Description of the security profile.
  final pulumi.Input<String?>? description,

  /// Name of the security profile v2 resource,
  /// in the format `organizations/{{org_name}}/securityProfilesV2/{{profile_id}}`.
  final pulumi.Input<String?>? name,

  /// The Apigee Organization associated with the Apigee Security Profile V2,
  /// in the format `organizations/{{org_name}}`.
  final pulumi.Input<String?>? orgId,

  /// A map of the assessment name and the assessment config.
  /// Structure is documented below.
  final pulumi.Input<List<SecurityProfileV2ProfileAssessmentConfig>?>?
  profileAssessmentConfigs,

  /// Resource ID of the security profile.
  final pulumi.Input<String?>? profileId,

  /// The timestamp at which this profile was most recently updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'name': ?name,
      'orgId': ?orgId,
      'profileAssessmentConfigs':
          ?pulumi.Input.mapOptionalInputValue<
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
      'profileId': ?profileId,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      orgId: pulumi.decodeOptionalInput(map['orgId'], pulumi.decodeString),
      profileAssessmentConfigs: pulumi.decodeOptionalInput(
        map['profileAssessmentConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityProfileV2ProfileAssessmentConfig.fromMap,
        ),
      ),
      profileId: pulumi.decodeOptionalInput(
        map['profileId'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
