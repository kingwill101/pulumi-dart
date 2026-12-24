// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Monitoring account destination.
class const MonitoringAccountDestinationResponse({
  /// The immutable ID  of the account.
  required final pulumi.Input<String> accountId,

  /// The resource ID of the monitoring account.
  final pulumi.Input<String?>? accountResourceId,

  /// A friendly name for the destination.
  /// This name should be unique across all destinations (regardless of type) within the data collection rule.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'accountResourceId': ?accountResourceId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      accountResourceId: pulumi.decodeOptionalInput(
        map['accountResourceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
