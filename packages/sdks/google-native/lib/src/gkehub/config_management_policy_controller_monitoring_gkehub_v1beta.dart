// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_management_policy_controller_monitoring_backends_item_gkehub_v1beta.dart';

/// PolicyControllerMonitoring specifies the backends Policy Controller should export metrics to. For example, to specify metrics should be exported to Cloud Monitoring and Prometheus, specify backends: ["cloudmonitoring", "prometheus"]
class const ConfigManagementPolicyControllerMonitoringGkehubV1beta({
  /// Specifies the list of backends Policy Controller will export to. An empty list would effectively disable metrics export.
  final pulumi.Input<
    List<ConfigManagementPolicyControllerMonitoringBackendsItemGkehubV1beta>?
  >?
  backends,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backends':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ConfigManagementPolicyControllerMonitoringBackendsItemGkehubV1beta
            >,
            List<String>
          >(
            backends,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigManagementPolicyControllerMonitoringBackendsItemGkehubV1beta,
                  String
                >(value, (value) => value.wireValue),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backends: pulumi.decodeOptionalInput(
        map['backends'],
        (value) => pulumi.decodeEnumList(
          value,
          ConfigManagementPolicyControllerMonitoringBackendsItemGkehubV1beta
              .fromValue,
        ),
      ),
    );
  }
}
