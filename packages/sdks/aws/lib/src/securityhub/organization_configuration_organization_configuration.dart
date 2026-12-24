// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OrganizationConfigurationOrganizationConfiguration({
  /// Indicates whether the organization uses local or central configuration. If using central configuration, `autoEnable` must be set to `false` and `autoEnableStandards` set to `NONE`. More information can be found in the [documentation for central configuration](https://docs.aws.amazon.com/securityhub/latest/userguide/central-configuration-intro.html). Valid values: `LOCAL`, `CENTRAL`.
  required final pulumi.Input<String> configurationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'configurationType': configurationType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationType: pulumi.decodeInput(
        map['configurationType'],
        pulumi.decodeString,
      ),
    );
  }
}
