// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security.dart';
import 'smtp.dart';
import 'snapshots.dart';
import 'users.dart';

/// Server configurations of a Grafana instance
class const GrafanaConfigurations({
  /// Grafana security settings
  final pulumi.Input<Security?>? security,

  /// Email server settings.
  /// https://grafana.com/docs/grafana/v9.0/setup-grafana/configure-grafana/#smtp
  final pulumi.Input<Smtp?>? smtp,

  /// Grafana Snapshots settings
  final pulumi.Input<Snapshots?>? snapshots,

  /// Grafana users settings
  final pulumi.Input<Users?>? users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'security':
          ?pulumi.Input.mapOptionalInputValue<Security, Map<String, dynamic>>(
            security,
            (value) => value.toMap(),
          ),
      'smtp': ?pulumi.Input.mapOptionalInputValue<Smtp, Map<String, dynamic>>(
        smtp,
        (value) => value.toMap(),
      ),
      'snapshots':
          ?pulumi.Input.mapOptionalInputValue<Snapshots, Map<String, dynamic>>(
            snapshots,
            (value) => value.toMap(),
          ),
      'users': ?pulumi.Input.mapOptionalInputValue<Users, Map<String, dynamic>>(
        users,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      security: pulumi.decodeOptionalObjectInput(
        map['security'],
        Security.fromMap,
      ),
      smtp: pulumi.decodeOptionalObjectInput(map['smtp'], Smtp.fromMap),
      snapshots: pulumi.decodeOptionalObjectInput(
        map['snapshots'],
        Snapshots.fromMap,
      ),
      users: pulumi.decodeOptionalObjectInput(map['users'], Users.fromMap),
    );
  }
}
