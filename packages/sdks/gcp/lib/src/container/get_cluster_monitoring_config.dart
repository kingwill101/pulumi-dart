// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_monitoring_config_advanced_datapath_observability_config.dart';
import 'get_cluster_monitoring_config_managed_prometheus.dart';

class const GetClusterMonitoringConfig({
  /// Configuration of Advanced Datapath Observability features.
  required final pulumi.Input<
    List<GetClusterMonitoringConfigAdvancedDatapathObservabilityConfig>
  >
  advancedDatapathObservabilityConfigs,

  /// GKE components exposing metrics. Valid values include SYSTEM_COMPONENTS, APISERVER, SCHEDULER, CONTROLLER_MANAGER, STORAGE, HPA, POD, DAEMONSET, DEPLOYMENT, STATEFULSET, WORKLOADS, KUBELET, CADVISOR, DCGM and JOBSET.
  required final pulumi.Input<List<String>> enableComponents,

  /// Configuration for Google Cloud Managed Services for Prometheus.
  required final pulumi.Input<List<GetClusterMonitoringConfigManagedPrometheus>>
  managedPrometheuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedDatapathObservabilityConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterMonitoringConfigAdvancedDatapathObservabilityConfig>,
            List<Map<String, dynamic>>
          >(
            advancedDatapathObservabilityConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterMonitoringConfigAdvancedDatapathObservabilityConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableComponents': enableComponents,
      'managedPrometheuses':
          pulumi.Input.mapInputValue<
            List<GetClusterMonitoringConfigManagedPrometheus>,
            List<Map<String, dynamic>>
          >(
            managedPrometheuses,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterMonitoringConfigManagedPrometheus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedDatapathObservabilityConfigs: pulumi.decodeInput(
        map['advancedDatapathObservabilityConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterMonitoringConfigAdvancedDatapathObservabilityConfig.fromMap,
        ),
      ),
      enableComponents: pulumi.decodeInput(
        map['enableComponents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      managedPrometheuses: pulumi.decodeInput(
        map['managedPrometheuses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterMonitoringConfigManagedPrometheus.fromMap,
        ),
      ),
    );
  }
}
