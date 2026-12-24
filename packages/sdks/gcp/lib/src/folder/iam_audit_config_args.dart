// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iam_audit_config_audit_log_config.dart';

/// {@template pulumi_folder_iam_audit_config_iam_audit_config_args_doc}
/// The set of arguments for IamAuditConfig.
/// {@endtemplate}
/// {@macro pulumi_folder_iam_audit_config_iam_audit_config_args_doc}
class const IamAuditConfigArgs({
  /// The configuration for logging of each type of permission.  This can be specified multiple times.  Structure is documented below.
  required final pulumi.Input<List<IamAuditConfigAuditLogConfig>>
  auditLogConfigs,

  /// The resource name of the folder the policy is attached to. Its format is folders/{folder_id}.
  required final pulumi.Input<String> folder,

  /// Service which will be enabled for audit logging.  The special value `allServices` covers all services.  Note that if there are gcp.folder.IamAuditConfig resources covering both `allServices` and a specific service then the union of the two AuditConfigs is used for that service: the `logTypes` specified in each `auditLogConfig` are enabled, and the `exemptedMembers` in each `auditLogConfig` are exempted.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditLogConfigs':
          pulumi.Input.mapInputValue<
            List<IamAuditConfigAuditLogConfig>,
            List<Map<String, dynamic>>
          >(
            auditLogConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  IamAuditConfigAuditLogConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'folder': folder,
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditLogConfigs: pulumi.decodeInput(
        map['auditLogConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          IamAuditConfigAuditLogConfig.fromMap,
        ),
      ),
      folder: pulumi.decodeInput(map['folder'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
