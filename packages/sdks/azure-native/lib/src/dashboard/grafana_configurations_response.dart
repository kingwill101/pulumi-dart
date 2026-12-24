// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_response.dart';
import 'smtp_response.dart';
import 'snapshots_response.dart';
import 'users_response.dart';

/// Server configurations of a Grafana instance
class const GrafanaConfigurationsResponse({
  /// Grafana security settings
  final pulumi.Input<SecurityResponse?>? security,

  /// Email server settings.
  /// https://grafana.com/docs/grafana/v9.0/setup-grafana/configure-grafana/#smtp
  final pulumi.Input<SmtpResponse?>? smtp,

  /// Grafana Snapshots settings
  final pulumi.Input<SnapshotsResponse?>? snapshots,

  /// Grafana users settings
  final pulumi.Input<UsersResponse?>? users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'security':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityResponse,
            Map<String, dynamic>
          >(security, (value) => value.toMap()),
      'smtp':
          ?pulumi.Input.mapOptionalInputValue<
            SmtpResponse,
            Map<String, dynamic>
          >(smtp, (value) => value.toMap()),
      'snapshots':
          ?pulumi.Input.mapOptionalInputValue<
            SnapshotsResponse,
            Map<String, dynamic>
          >(snapshots, (value) => value.toMap()),
      'users':
          ?pulumi.Input.mapOptionalInputValue<
            UsersResponse,
            Map<String, dynamic>
          >(users, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      security: pulumi.decodeOptionalObjectInput(
        map['security'],
        SecurityResponse.fromMap,
      ),
      smtp: pulumi.decodeOptionalObjectInput(map['smtp'], SmtpResponse.fromMap),
      snapshots: pulumi.decodeOptionalObjectInput(
        map['snapshots'],
        SnapshotsResponse.fromMap,
      ),
      users: pulumi.decodeOptionalObjectInput(
        map['users'],
        UsersResponse.fromMap,
      ),
    );
  }
}
