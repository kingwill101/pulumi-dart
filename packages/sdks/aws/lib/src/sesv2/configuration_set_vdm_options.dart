// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_set_vdm_options_dashboard_options.dart';
import 'configuration_set_vdm_options_guardian_options.dart';

class const ConfigurationSetVdmOptions({
  /// Additional settings for your VDM configuration as applicable to the Dashboard. See `dashboardOptions` Block for details.
  final pulumi.Input<ConfigurationSetVdmOptionsDashboardOptions?>?
  dashboardOptions,

  /// Additional settings for your VDM configuration as applicable to the Guardian. See `guardianOptions` Block for details.
  final pulumi.Input<ConfigurationSetVdmOptionsGuardianOptions?>?
  guardianOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dashboardOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationSetVdmOptionsDashboardOptions,
            Map<String, dynamic>
          >(dashboardOptions, (value) => value.toMap()),
      'guardianOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationSetVdmOptionsGuardianOptions,
            Map<String, dynamic>
          >(guardianOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dashboardOptions: pulumi.decodeOptionalObjectInput(
        map['dashboardOptions'],
        ConfigurationSetVdmOptionsDashboardOptions.fromMap,
      ),
      guardianOptions: pulumi.decodeOptionalObjectInput(
        map['guardianOptions'],
        ConfigurationSetVdmOptionsGuardianOptions.fromMap,
      ),
    );
  }
}
