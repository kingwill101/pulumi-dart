// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Non Azure query for the update configuration.
class const NonAzureQueryPropertiesResponse({
  /// Log Analytics Saved Search name.
  final pulumi.Input<String?>? functionAlias,

  /// Workspace Id for Log Analytics in which the saved Search is resided.
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionAlias': ?functionAlias,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionAlias: pulumi.decodeOptionalInput(
        map['functionAlias'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
