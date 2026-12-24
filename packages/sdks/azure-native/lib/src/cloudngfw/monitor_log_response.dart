// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// MonitorLog configurations
class const MonitorLogResponse({
  /// Resource ID of MonitorLog
  final pulumi.Input<String?>? id,

  /// Primary Key value for Monitor
  final pulumi.Input<String?>? primaryKey,

  /// Secondary Key value for Monitor
  final pulumi.Input<String?>? secondaryKey,

  /// Subscription Id
  final pulumi.Input<String?>? subscriptionId,

  /// MonitorLog workspace
  final pulumi.Input<String?>? workspace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'primaryKey': ?primaryKey,
      'secondaryKey': ?secondaryKey,
      'subscriptionId': ?subscriptionId,
      'workspace': ?workspace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      primaryKey: pulumi.decodeOptionalInput(
        map['primaryKey'],
        pulumi.decodeString,
      ),
      secondaryKey: pulumi.decodeOptionalInput(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      workspace: pulumi.decodeOptionalInput(
        map['workspace'],
        pulumi.decodeString,
      ),
    );
  }
}
