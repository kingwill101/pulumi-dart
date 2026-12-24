// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_template_placement_managed_cluster_config_security_config_kerberos_config.dart';

class const WorkflowTemplatePlacementManagedClusterConfigSecurityConfig({
  /// Kerberos related configuration.
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigSecurityConfigKerberosConfig?
  >?
  kerberosConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kerberosConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigSecurityConfigKerberosConfig,
            Map<String, dynamic>
          >(kerberosConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kerberosConfig: pulumi.decodeOptionalObjectInput(
        map['kerberosConfig'],
        WorkflowTemplatePlacementManagedClusterConfigSecurityConfigKerberosConfig
            .fromMap,
      ),
    );
  }
}
