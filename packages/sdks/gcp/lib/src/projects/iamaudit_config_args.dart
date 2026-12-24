// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iamaudit_config_audit_log_config.dart';

/// {@template pulumi_projects_i_amaudit_config_iamaudit_config_args_doc}
/// The set of arguments for IAMAuditConfig.
/// {@endtemplate}
/// {@macro pulumi_projects_i_amaudit_config_iamaudit_config_args_doc}
class const IAMAuditConfigArgs({
  /// The configuration for logging of each type of permission.  This can be specified multiple times.  Structure is documented below.
  required final pulumi.Input<List<IAMAuditConfigAuditLogConfig>>
  auditLogConfigs,

  /// The project id of the target project. This is not
  /// inferred from the provider.
  required final pulumi.Input<String> project,

  /// Service which will be enabled for audit logging.  The special value `allServices` covers all services.  Note that if there are gcp.projects.IAMAuditConfig resources covering both `allServices` and a specific service then the union of the two AuditConfigs is used for that service: the `logTypes` specified in each `auditLogConfig` are enabled, and the `exemptedMembers` in each `auditLogConfig` are exempted.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditLogConfigs':
          pulumi.Input.mapInputValue<
            List<IAMAuditConfigAuditLogConfig>,
            List<Map<String, dynamic>>
          >(
            auditLogConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  IAMAuditConfigAuditLogConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': project,
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditLogConfigs: pulumi.decodeInput(
        map['auditLogConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          IAMAuditConfigAuditLogConfig.fromMap,
        ),
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
