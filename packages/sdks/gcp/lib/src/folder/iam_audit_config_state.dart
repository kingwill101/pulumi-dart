// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iam_audit_config_audit_log_config.dart';

/// Input properties used for looking up and filtering IamAuditConfig resources.
class const IamAuditConfigState({
  /// The configuration for logging of each type of permission.  This can be specified multiple times.  Structure is documented below.
  final pulumi.Input<List<IamAuditConfigAuditLogConfig>?>? auditLogConfigs,

  /// (Computed) The etag of the folder's IAM policy.
  final pulumi.Input<String?>? etag,

  /// The resource name of the folder the policy is attached to. Its format is folders/{folder_id}.
  final pulumi.Input<String?>? folder,

  /// Service which will be enabled for audit logging.  The special value `allServices` covers all services.  Note that if there are gcp.folder.IamAuditConfig resources covering both `allServices` and a specific service then the union of the two AuditConfigs is used for that service: the `logTypes` specified in each `auditLogConfig` are enabled, and the `exemptedMembers` in each `auditLogConfig` are exempted.
  final pulumi.Input<String?>? service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditLogConfigs':
          ?pulumi.Input.mapOptionalInputValue<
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
      'etag': ?etag,
      'folder': ?folder,
      'service': ?service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditLogConfigs: pulumi.decodeOptionalInput(
        map['auditLogConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          IamAuditConfigAuditLogConfig.fromMap,
        ),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      folder: pulumi.decodeOptionalInput(map['folder'], pulumi.decodeString),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
    );
  }
}
