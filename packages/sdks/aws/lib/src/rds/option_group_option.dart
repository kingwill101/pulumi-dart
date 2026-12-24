// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'option_group_option_option_setting.dart';

class const OptionGroupOption({
  /// List of DB Security Groups for which the option is enabled.
  final pulumi.Input<List<String>?>? dbSecurityGroupMemberships,

  /// Name of the option (e.g., MEMCACHED).
  required final pulumi.Input<String> optionName,

  /// Option settings to apply. See `optionSettings` Block below for more details.
  final pulumi.Input<List<OptionGroupOptionOptionSetting>?>? optionSettings,

  /// Port number when connecting to the option (e.g., 11211). Leaving out or removing `port` from your configuration does not remove or clear a port from the option in AWS. AWS may assign a default port. Not including `port` in your configuration means that the AWS provider will ignore a previously set value, a value set by AWS, and any port changes.
  final pulumi.Input<int?>? port,

  /// Version of the option (e.g., 13.1.0.0). Leaving out or removing `version` from your configuration does not remove or clear a version from the option in AWS. AWS may assign a default version. Not including `version` in your configuration means that the AWS provider will ignore a previously set value, a value set by AWS, and any version changes.
  final pulumi.Input<String?>? version,

  /// List of VPC Security Groups for which the option is enabled.
  final pulumi.Input<List<String>?>? vpcSecurityGroupMemberships,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbSecurityGroupMemberships': ?dbSecurityGroupMemberships,
      'optionName': optionName,
      'optionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<OptionGroupOptionOptionSetting>,
            List<Map<String, dynamic>>
          >(
            optionSettings,
            (value) =>
                pulumi.Input.encodeList<
                  OptionGroupOptionOptionSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'port': ?port,
      'version': ?version,
      'vpcSecurityGroupMemberships': ?vpcSecurityGroupMemberships,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbSecurityGroupMemberships: pulumi.decodeOptionalInput(
        map['dbSecurityGroupMemberships'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      optionName: pulumi.decodeInput(map['optionName'], pulumi.decodeString),
      optionSettings: pulumi.decodeOptionalInput(
        map['optionSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          OptionGroupOptionOptionSetting.fromMap,
        ),
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      vpcSecurityGroupMemberships: pulumi.decodeOptionalInput(
        map['vpcSecurityGroupMemberships'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
