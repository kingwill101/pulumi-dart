// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Workload instance model properties.
class const WorkloadInstanceModelProperties({
  /// Workload instance model custom properties.
  final pulumi.Input<dynamic>? customProperties,

  /// Gets or sets the display name.
  final pulumi.Input<String?>? displayName,

  /// Gets or Sets the master site name.
  final pulumi.Input<String?>? masterSiteName,

  /// Gets or sets the migrate agent id associated with the workload instance.
  final pulumi.Input<String?>? migrateAgentId,

  /// Gets or sets the workload instance name.
  final pulumi.Input<String?>? name,

  /// Gets or sets the source name.
  final pulumi.Input<String?>? sourceName,

  /// Gets or sets the source platform.
  final pulumi.Input<String?>? sourcePlatform,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customProperties': ?customProperties,
      'displayName': ?displayName,
      'masterSiteName': ?masterSiteName,
      'migrateAgentId': ?migrateAgentId,
      'name': ?name,
      'sourceName': ?sourceName,
      'sourcePlatform': ?sourcePlatform,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customProperties: pulumi.decodeOptionalInput(
        map['customProperties'],
        (value) => value,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      masterSiteName: pulumi.decodeOptionalInput(
        map['masterSiteName'],
        pulumi.decodeString,
      ),
      migrateAgentId: pulumi.decodeOptionalInput(
        map['migrateAgentId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sourceName: pulumi.decodeOptionalInput(
        map['sourceName'],
        pulumi.decodeString,
      ),
      sourcePlatform: pulumi.decodeOptionalInput(
        map['sourcePlatform'],
        pulumi.decodeString,
      ),
    );
  }
}
