// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_default_cluster_config_compliance_posture_config_compliance_standard.dart';

class const FleetDefaultClusterConfigCompliancePostureConfig({
  /// List of enabled compliance standards.
  /// Structure is documented below.
  final pulumi.Input<
    List<FleetDefaultClusterConfigCompliancePostureConfigComplianceStandard>?
  >?
  complianceStandards,

  /// Sets which mode to use for Compliance Posture features.
  /// Possible values are: `DISABLED`, `ENABLED`.
  final pulumi.Input<String?>? mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'complianceStandards':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              FleetDefaultClusterConfigCompliancePostureConfigComplianceStandard
            >,
            List<Map<String, dynamic>>
          >(
            complianceStandards,
            (value) =>
                pulumi.Input.encodeList<
                  FleetDefaultClusterConfigCompliancePostureConfigComplianceStandard,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mode': ?mode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      complianceStandards: pulumi.decodeOptionalInput(
        map['complianceStandards'],
        (value) => pulumi.decodeObjectList(
          value,
          FleetDefaultClusterConfigCompliancePostureConfigComplianceStandard
              .fromMap,
        ),
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
    );
  }
}
