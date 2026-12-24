// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutomationAction({
  /// A connection string to send data to the target Event Hub namespace, this should include a key with send permissions.
  ///
  /// &gt; **Note:** `connectionString` is required when `type` is `EventHub`.
  final pulumi.Input<String?>? connectionString,

  /// The resource id of the target Logic App, Event Hub namespace or Log Analytics workspace.
  required final pulumi.Input<String> resourceId,

  /// The callback URL to trigger the Logic App that will receive and process data sent by this automation. This can be found in the Azure Portal under "See trigger history"
  ///
  /// &gt; **Note:** `triggerUrl` is required when `type` is `LogicApp`.
  final pulumi.Input<String?>? triggerUrl,

  /// Type of Azure resource to send data to. Possible values are `EventHub`, `LogicApp` and `Workspace`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionString': ?connectionString,
      'resourceId': resourceId,
      'triggerUrl': ?triggerUrl,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      triggerUrl: pulumi.decodeOptionalInput(
        map['triggerUrl'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
