// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWindowsFileSystemAuditLogConfiguration({
  /// ARN for the destination of the audit logs.
  required final pulumi.Input<String> auditLogDestination,

  /// Attempt type logged by Amazon FSx for file and folder accesses.
  required final pulumi.Input<String> fileAccessAuditLogLevel,

  /// Attempt type logged by Amazon FSx for file share accesses.
  required final pulumi.Input<String> fileShareAccessAuditLogLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditLogDestination': auditLogDestination,
      'fileAccessAuditLogLevel': fileAccessAuditLogLevel,
      'fileShareAccessAuditLogLevel': fileShareAccessAuditLogLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditLogDestination: pulumi.decodeInput(
        map['auditLogDestination'],
        pulumi.decodeString,
      ),
      fileAccessAuditLogLevel: pulumi.decodeInput(
        map['fileAccessAuditLogLevel'],
        pulumi.decodeString,
      ),
      fileShareAccessAuditLogLevel: pulumi.decodeInput(
        map['fileShareAccessAuditLogLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
