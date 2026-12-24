// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_profile_type.dart';
import 'threat_prevention_profile.dart';

/// {@template pulumi_networksecurity_v1beta1_security_profile_args_doc}
/// The set of arguments for SecurityProfile.
/// {@endtemplate}
/// {@macro pulumi_networksecurity_v1beta1_security_profile_args_doc}
class const SecurityProfileArgs({
  /// Optional. An optional description of the profile. Max length 512 characters.
  final pulumi.Input<String?>? description,

  /// Optional. Labels as key value pairs.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Immutable. Identifier. Name of the SecurityProfile resource. It matches pattern `projects|organizations/*/locations/{location}/securityProfiles/{security_profile}`.
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,

  /// Required. Short name of the SecurityProfile resource to be created. This value should be 1-63 characters long, containing only letters, numbers, hyphens, and underscores, and should not start with a number. E.g. "security_profile1".
  required final pulumi.Input<String> securityProfileId,

  /// The threat prevention configuration for the SecurityProfile.
  final pulumi.Input<ThreatPreventionProfile?>? threatPreventionProfile,

  /// Immutable. The single ProfileType that the SecurityProfile resource configures.
  final pulumi.Input<SecurityProfileType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'organizationId': organizationId,
      'securityProfileId': securityProfileId,
      'threatPreventionProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ThreatPreventionProfile,
            Map<String, dynamic>
          >(threatPreventionProfile, (value) => value.toMap()),
      'type': ?pulumi.Input.mapOptionalInputValue<SecurityProfileType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      securityProfileId: pulumi.decodeInput(
        map['securityProfileId'],
        pulumi.decodeString,
      ),
      threatPreventionProfile: pulumi.decodeOptionalObjectInput(
        map['threatPreventionProfile'],
        ThreatPreventionProfile.fromMap,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        SecurityProfileType.fromValue,
      ),
    );
  }
}
