// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_configuration_set_vdm_option_dashboard_option.dart';
import 'get_configuration_set_vdm_option_guardian_option.dart';

class const GetConfigurationSetVdmOption({
  /// Additional settings for your VDM configuration as applicable to the Dashboard.
  required final pulumi.Input<List<GetConfigurationSetVdmOptionDashboardOption>>
  dashboardOptions,

  /// Additional settings for your VDM configuration as applicable to the Guardian.
  required final pulumi.Input<List<GetConfigurationSetVdmOptionGuardianOption>>
  guardianOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dashboardOptions':
          pulumi.Input.mapInputValue<
            List<GetConfigurationSetVdmOptionDashboardOption>,
            List<Map<String, dynamic>>
          >(
            dashboardOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetConfigurationSetVdmOptionDashboardOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'guardianOptions':
          pulumi.Input.mapInputValue<
            List<GetConfigurationSetVdmOptionGuardianOption>,
            List<Map<String, dynamic>>
          >(
            guardianOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetConfigurationSetVdmOptionGuardianOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dashboardOptions: pulumi.decodeInput(
        map['dashboardOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfigurationSetVdmOptionDashboardOption.fromMap,
        ),
      ),
      guardianOptions: pulumi.decodeInput(
        map['guardianOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfigurationSetVdmOptionGuardianOption.fromMap,
        ),
      ),
    );
  }
}
