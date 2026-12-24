// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_audit_options_response_gameservices_v1beta.dart';
import 'counter_options_response_gameservices_v1beta.dart';
import 'data_access_options_response_gameservices_v1beta.dart';

/// Specifies what kind of log the caller must write
class const LogConfigResponseGameservicesV1beta({
  /// Cloud audit options.
  required final pulumi.Input<CloudAuditOptionsResponseGameservicesV1beta>
  cloudAudit,

  /// Counter options.
  required final pulumi.Input<CounterOptionsResponseGameservicesV1beta> counter,

  /// Data access options.
  required final pulumi.Input<DataAccessOptionsResponseGameservicesV1beta>
  dataAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudAudit':
          pulumi.Input.mapInputValue<
            CloudAuditOptionsResponseGameservicesV1beta,
            Map<String, dynamic>
          >(cloudAudit, (value) => value.toMap()),
      'counter':
          pulumi.Input.mapInputValue<
            CounterOptionsResponseGameservicesV1beta,
            Map<String, dynamic>
          >(counter, (value) => value.toMap()),
      'dataAccess':
          pulumi.Input.mapInputValue<
            DataAccessOptionsResponseGameservicesV1beta,
            Map<String, dynamic>
          >(dataAccess, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudAudit: pulumi.decodeObjectInput(
        map['cloudAudit'],
        CloudAuditOptionsResponseGameservicesV1beta.fromMap,
      ),
      counter: pulumi.decodeObjectInput(
        map['counter'],
        CounterOptionsResponseGameservicesV1beta.fromMap,
      ),
      dataAccess: pulumi.decodeObjectInput(
        map['dataAccess'],
        DataAccessOptionsResponseGameservicesV1beta.fromMap,
      ),
    );
  }
}
