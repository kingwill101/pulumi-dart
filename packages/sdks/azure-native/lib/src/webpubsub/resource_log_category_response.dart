// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource log category configuration of a Microsoft.SignalRService resource.
class const ResourceLogCategoryResponse({
  /// Indicates whether or the resource log category is enabled.
  /// Available values: true, false.
  /// Case insensitive.
  final pulumi.Input<String?>? enabled,

  /// Gets or sets the resource log category's name.
  /// Available values: ConnectivityLogs, MessagingLogs.
  /// Case insensitive.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': ?enabled, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
