// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'helm_mapping_rule_profile.dart';

/// Azure arc kubernetes deploy mapping rule profile.
class const AzureArcKubernetesDeployMappingRuleProfile({
  /// The application enablement.
  final pulumi.Input<dynamic>? applicationEnablement,

  /// The helm mapping rule profile.
  final pulumi.Input<HelmMappingRuleProfile?>? helmMappingRuleProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationEnablement': ?applicationEnablement,
      'helmMappingRuleProfile':
          ?pulumi.Input.mapOptionalInputValue<
            HelmMappingRuleProfile,
            Map<String, dynamic>
          >(helmMappingRuleProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationEnablement: pulumi.decodeOptionalInput(
        map['applicationEnablement'],
        (value) => value,
      ),
      helmMappingRuleProfile: pulumi.decodeOptionalObjectInput(
        map['helmMappingRuleProfile'],
        HelmMappingRuleProfile.fromMap,
      ),
    );
  }
}
