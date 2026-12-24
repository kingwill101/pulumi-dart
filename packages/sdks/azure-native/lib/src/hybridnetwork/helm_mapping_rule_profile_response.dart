// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'helm_mapping_rule_profile_response_options.dart';

/// Helm mapping rule profile
class const HelmMappingRuleProfileResponse({
  /// Helm package version.
  final pulumi.Input<String?>? helmPackageVersion,

  /// The helm deployment options
  final pulumi.Input<HelmMappingRuleProfileResponseOptions?>? options,

  /// Helm release name.
  final pulumi.Input<String?>? releaseName,

  /// Helm release namespace.
  final pulumi.Input<String?>? releaseNamespace,

  /// Helm release values.
  final pulumi.Input<String?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'helmPackageVersion': ?helmPackageVersion,
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            HelmMappingRuleProfileResponseOptions,
            Map<String, dynamic>
          >(options, (value) => value.toMap()),
      'releaseName': ?releaseName,
      'releaseNamespace': ?releaseNamespace,
      'values': ?values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      helmPackageVersion: pulumi.decodeOptionalInput(
        map['helmPackageVersion'],
        pulumi.decodeString,
      ),
      options: pulumi.decodeOptionalObjectInput(
        map['options'],
        HelmMappingRuleProfileResponseOptions.fromMap,
      ),
      releaseName: pulumi.decodeOptionalInput(
        map['releaseName'],
        pulumi.decodeString,
      ),
      releaseNamespace: pulumi.decodeOptionalInput(
        map['releaseNamespace'],
        pulumi.decodeString,
      ),
      values: pulumi.decodeOptionalInput(map['values'], pulumi.decodeString),
    );
  }
}
