// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GroupDiagnosticsLogAnalytics({
  /// The log type which should be used. Possible values are `ContainerInsights` and `ContainerInstanceLogs`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? logType,

  /// Any metadata required for Log Analytics. Changing this forces a new resource to be created.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The Workspace ID of the Log Analytics Workspace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> workspaceId,

  /// The Workspace Key of the Log Analytics Workspace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> workspaceKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logType': ?logType,
      'metadata': ?metadata,
      'workspaceId': workspaceId,
      'workspaceKey': workspaceKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logType: pulumi.decodeOptionalInput(map['logType'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
      workspaceKey: pulumi.decodeInput(
        map['workspaceKey'],
        pulumi.decodeString,
      ),
    );
  }
}
