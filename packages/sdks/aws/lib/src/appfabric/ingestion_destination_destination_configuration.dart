// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ingestion_destination_destination_configuration_audit_log.dart';

class const IngestionDestinationDestinationConfiguration({
  /// Audit log destination configuration. See `destination_configuration.audit_log` Block below.
  required final pulumi.Input<
    IngestionDestinationDestinationConfigurationAuditLog
  >
  auditLog,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditLog':
          pulumi.Input.mapInputValue<
            IngestionDestinationDestinationConfigurationAuditLog,
            Map<String, dynamic>
          >(auditLog, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditLog: pulumi.decodeObjectInput(
        map['auditLog'],
        IngestionDestinationDestinationConfigurationAuditLog.fromMap,
      ),
    );
  }
}
