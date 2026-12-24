// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_scanning_configuration_rule.dart';

/// Input properties used for looking up and filtering RegistryScanningConfiguration resources.
class const RegistryScanningConfigurationState({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The registry ID the scanning configuration applies to.
  final pulumi.Input<String?>? registryId,

  /// One or multiple blocks specifying scanning rules to determine which repository filters are used and at what frequency scanning will occur. See below for schema.
  final pulumi.Input<List<RegistryScanningConfigurationRule>?>? rules,

  /// the scanning type to set for the registry. Can be either `ENHANCED` or `BASIC`.
  final pulumi.Input<String?>? scanType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'registryId': ?registryId,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegistryScanningConfigurationRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  RegistryScanningConfigurationRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scanType': ?scanType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      registryId: pulumi.decodeOptionalInput(
        map['registryId'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          RegistryScanningConfigurationRule.fromMap,
        ),
      ),
      scanType: pulumi.decodeOptionalInput(
        map['scanType'],
        pulumi.decodeString,
      ),
    );
  }
}
