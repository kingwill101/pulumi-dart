// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ingestion_destination_processing_configuration_audit_log.dart';

class const IngestionDestinationProcessingConfiguration({
  /// Audit log processing configuration. See `processing_configuration.audit_log` Block below.
  required final pulumi.Input<
    IngestionDestinationProcessingConfigurationAuditLog
  >
  auditLog,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditLog':
          pulumi.Input.mapInputValue<
            IngestionDestinationProcessingConfigurationAuditLog,
            Map<String, dynamic>
          >(auditLog, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditLog: pulumi.decodeObjectInput(
        map['auditLog'],
        IngestionDestinationProcessingConfigurationAuditLog.fromMap,
      ),
    );
  }
}
