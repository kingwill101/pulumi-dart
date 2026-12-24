// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_audit_options_gameservices_v1beta.dart';
import 'counter_options_gameservices_v1beta.dart';
import 'data_access_options_gameservices_v1beta.dart';

/// Specifies what kind of log the caller must write
class const LogConfigGameservicesV1beta({
  /// Cloud audit options.
  final pulumi.Input<CloudAuditOptionsGameservicesV1beta?>? cloudAudit,

  /// Counter options.
  final pulumi.Input<CounterOptionsGameservicesV1beta?>? counter,

  /// Data access options.
  final pulumi.Input<DataAccessOptionsGameservicesV1beta?>? dataAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudAudit':
          ?pulumi.Input.mapOptionalInputValue<
            CloudAuditOptionsGameservicesV1beta,
            Map<String, dynamic>
          >(cloudAudit, (value) => value.toMap()),
      'counter':
          ?pulumi.Input.mapOptionalInputValue<
            CounterOptionsGameservicesV1beta,
            Map<String, dynamic>
          >(counter, (value) => value.toMap()),
      'dataAccess':
          ?pulumi.Input.mapOptionalInputValue<
            DataAccessOptionsGameservicesV1beta,
            Map<String, dynamic>
          >(dataAccess, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudAudit: pulumi.decodeOptionalObjectInput(
        map['cloudAudit'],
        CloudAuditOptionsGameservicesV1beta.fromMap,
      ),
      counter: pulumi.decodeOptionalObjectInput(
        map['counter'],
        CounterOptionsGameservicesV1beta.fromMap,
      ),
      dataAccess: pulumi.decodeOptionalObjectInput(
        map['dataAccess'],
        DataAccessOptionsGameservicesV1beta.fromMap,
      ),
    );
  }
}
