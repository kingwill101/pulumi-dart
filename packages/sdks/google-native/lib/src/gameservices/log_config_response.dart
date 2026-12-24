// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_audit_options_response.dart';
import 'counter_options_response.dart';
import 'data_access_options_response.dart';

/// Specifies what kind of log the caller must write
class const LogConfigResponse({
  /// Cloud audit options.
  required final pulumi.Input<CloudAuditOptionsResponse> cloudAudit,

  /// Counter options.
  required final pulumi.Input<CounterOptionsResponse> counter,

  /// Data access options.
  required final pulumi.Input<DataAccessOptionsResponse> dataAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudAudit':
          pulumi.Input.mapInputValue<
            CloudAuditOptionsResponse,
            Map<String, dynamic>
          >(cloudAudit, (value) => value.toMap()),
      'counter':
          pulumi.Input.mapInputValue<
            CounterOptionsResponse,
            Map<String, dynamic>
          >(counter, (value) => value.toMap()),
      'dataAccess':
          pulumi.Input.mapInputValue<
            DataAccessOptionsResponse,
            Map<String, dynamic>
          >(dataAccess, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudAudit: pulumi.decodeObjectInput(
        map['cloudAudit'],
        CloudAuditOptionsResponse.fromMap,
      ),
      counter: pulumi.decodeObjectInput(
        map['counter'],
        CounterOptionsResponse.fromMap,
      ),
      dataAccess: pulumi.decodeObjectInput(
        map['dataAccess'],
        DataAccessOptionsResponse.fromMap,
      ),
    );
  }
}
