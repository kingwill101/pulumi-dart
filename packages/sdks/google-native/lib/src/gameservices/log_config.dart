// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_audit_options.dart';
import 'counter_options.dart';
import 'data_access_options.dart';

/// Specifies what kind of log the caller must write
class const LogConfig({
  /// Cloud audit options.
  final pulumi.Input<CloudAuditOptions?>? cloudAudit,

  /// Counter options.
  final pulumi.Input<CounterOptions?>? counter,

  /// Data access options.
  final pulumi.Input<DataAccessOptions?>? dataAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudAudit':
          ?pulumi.Input.mapOptionalInputValue<
            CloudAuditOptions,
            Map<String, dynamic>
          >(cloudAudit, (value) => value.toMap()),
      'counter':
          ?pulumi.Input.mapOptionalInputValue<
            CounterOptions,
            Map<String, dynamic>
          >(counter, (value) => value.toMap()),
      'dataAccess':
          ?pulumi.Input.mapOptionalInputValue<
            DataAccessOptions,
            Map<String, dynamic>
          >(dataAccess, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudAudit: pulumi.decodeOptionalObjectInput(
        map['cloudAudit'],
        CloudAuditOptions.fromMap,
      ),
      counter: pulumi.decodeOptionalObjectInput(
        map['counter'],
        CounterOptions.fromMap,
      ),
      dataAccess: pulumi.decodeOptionalObjectInput(
        map['dataAccess'],
        DataAccessOptions.fromMap,
      ),
    );
  }
}
