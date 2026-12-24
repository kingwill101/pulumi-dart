// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_profile_config.dart';
import 'google_cloud_apigee_v1_security_profile_scoring_config.dart';

/// {@template pulumi_apigee_v1_security_profile_args_doc}
/// The set of arguments for SecurityProfile.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_security_profile_args_doc}
class const SecurityProfileArgs({
  /// Description of the security profile.
  final pulumi.Input<String?>? description,

  /// Display name of the security profile.
  final pulumi.Input<String?>? displayName,

  /// List of environments attached to security profile.
  final pulumi.Input<List<Map<String, dynamic>>?>? environments,

  /// Immutable. Name of the security profile resource. Format: organizations/{org}/securityProfiles/{profile}
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,

  /// Customized profile configuration that computes the security score.
  required final pulumi.Input<GoogleCloudApigeeV1ProfileConfig> profileConfig,

  /// List of profile scoring configs in this revision.
  final pulumi.Input<List<GoogleCloudApigeeV1SecurityProfileScoringConfig>?>?
  scoringConfigs,

  /// Required. The ID to use for the SecurityProfile, which will become the final component of the action's resource name. This value should be 1-63 characters and validated by "(^[a-z]([a-z0-9-]{0,61}[a-z0-9])?$)".
  required final pulumi.Input<String> securityProfileId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'environments': ?environments,
      'name': ?name,
      'organizationId': organizationId,
      'profileConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudApigeeV1ProfileConfig,
            Map<String, dynamic>
          >(profileConfig, (value) => value.toMap()),
      'scoringConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudApigeeV1SecurityProfileScoringConfig>,
            List<Map<String, dynamic>>
          >(
            scoringConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudApigeeV1SecurityProfileScoringConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'securityProfileId': securityProfileId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      environments: pulumi.decodeOptionalInput(
        map['environments'],
        (value) => pulumi.decodeList(
          value,
          (value) => (value as Map).cast<String, dynamic>(),
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      profileConfig: pulumi.decodeObjectInput(
        map['profileConfig'],
        GoogleCloudApigeeV1ProfileConfig.fromMap,
      ),
      scoringConfigs: pulumi.decodeOptionalInput(
        map['scoringConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1SecurityProfileScoringConfig.fromMap,
        ),
      ),
      securityProfileId: pulumi.decodeInput(
        map['securityProfileId'],
        pulumi.decodeString,
      ),
    );
  }
}
