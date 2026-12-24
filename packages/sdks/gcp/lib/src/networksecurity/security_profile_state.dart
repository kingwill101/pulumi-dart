// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_profile_custom_intercept_profile.dart';
import 'security_profile_custom_mirroring_profile.dart';
import 'security_profile_threat_prevention_profile.dart';
import 'security_profile_url_filtering_profile.dart';
import 'security_profile_wildfire_analysis_profile.dart';

/// Input properties used for looking up and filtering SecurityProfile resources.
class const SecurityProfileState({
  /// Time the security profile was created in UTC.
  final pulumi.Input<String?>? createTime,

  /// The configuration for defining the Intercept Endpoint Group used to
  /// intercept traffic to third-party firewall appliances.
  /// Structure is documented below.
  final pulumi.Input<SecurityProfileCustomInterceptProfile?>?
  customInterceptProfile,

  /// The configuration for defining the Mirroring Endpoint Group used to
  /// mirror traffic to third-party collectors.
  /// Structure is documented below.
  final pulumi.Input<SecurityProfileCustomMirroringProfile?>?
  customMirroringProfile,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of the security profile. The Max length is 512 characters.
  final pulumi.Input<String?>? description,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// This checksum is computed by the server based on the value of other fields,
  /// and may be sent on update and delete requests to ensure the client has an up-to-date
  /// value before proceeding.
  final pulumi.Input<String?>? etag,

  /// A map of key/value label pairs to assign to the resource.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location of the security profile.
  /// The default value is `global`.
  final pulumi.Input<String?>? location,

  /// The name of the security profile resource.
  final pulumi.Input<String?>? name,

  /// The name of the parent this security profile belongs to.
  /// Format: `organizations/{organization_id}` or `projects/{project_id}`.
  final pulumi.Input<String?>? parent,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Server-defined URL of this resource.
  final pulumi.Input<String?>? selfLink,

  /// The threat prevention configuration for the security profile.
  /// Structure is documented below.
  final pulumi.Input<SecurityProfileThreatPreventionProfile?>?
  threatPreventionProfile,

  /// The type of security profile.
  /// Possible values are: `THREAT_PREVENTION`, `URL_FILTERING`, `CUSTOM_MIRRORING`, `CUSTOM_INTERCEPT`, `WILDFIRE_ANALYSIS`.
  final pulumi.Input<String?>? type,

  /// Time the security profile was updated in UTC.
  final pulumi.Input<String?>? updateTime,

  /// The url filtering configuration for the security profile.
  /// Structure is documented below.
  final pulumi.Input<SecurityProfileUrlFilteringProfile?>? urlFilteringProfile,

  /// The wildfire analysis configuration for the security profile.
  /// Structure is documented below.
  final pulumi.Input<SecurityProfileWildfireAnalysisProfile?>?
  wildfireAnalysisProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'customInterceptProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityProfileCustomInterceptProfile,
            Map<String, dynamic>
          >(customInterceptProfile, (value) => value.toMap()),
      'customMirroringProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityProfileCustomMirroringProfile,
            Map<String, dynamic>
          >(customMirroringProfile, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'effectiveLabels': ?effectiveLabels,
      'etag': ?etag,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'parent': ?parent,
      'pulumiLabels': ?pulumiLabels,
      'selfLink': ?selfLink,
      'threatPreventionProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityProfileThreatPreventionProfile,
            Map<String, dynamic>
          >(threatPreventionProfile, (value) => value.toMap()),
      'type': ?type,
      'updateTime': ?updateTime,
      'urlFilteringProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityProfileUrlFilteringProfile,
            Map<String, dynamic>
          >(urlFilteringProfile, (value) => value.toMap()),
      'wildfireAnalysisProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityProfileWildfireAnalysisProfile,
            Map<String, dynamic>
          >(wildfireAnalysisProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      customInterceptProfile: pulumi.decodeOptionalObjectInput(
        map['customInterceptProfile'],
        SecurityProfileCustomInterceptProfile.fromMap,
      ),
      customMirroringProfile: pulumi.decodeOptionalObjectInput(
        map['customMirroringProfile'],
        SecurityProfileCustomMirroringProfile.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      threatPreventionProfile: pulumi.decodeOptionalObjectInput(
        map['threatPreventionProfile'],
        SecurityProfileThreatPreventionProfile.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      urlFilteringProfile: pulumi.decodeOptionalObjectInput(
        map['urlFilteringProfile'],
        SecurityProfileUrlFilteringProfile.fromMap,
      ),
      wildfireAnalysisProfile: pulumi.decodeOptionalObjectInput(
        map['wildfireAnalysisProfile'],
        SecurityProfileWildfireAnalysisProfile.fromMap,
      ),
    );
  }
}
