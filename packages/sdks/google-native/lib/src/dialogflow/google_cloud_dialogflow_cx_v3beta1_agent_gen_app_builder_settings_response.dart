// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings for Gen App Builder.
class const GoogleCloudDialogflowCxV3beta1AgentGenAppBuilderSettingsResponse({
  /// The full name of the Gen App Builder engine related to this agent if there is one. Format: `projects/{Project ID}/locations/{Location ID}/collections/{Collection ID}/engines/{Engine ID}`
  required final pulumi.Input<String> engine,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'engine': engine};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(engine: pulumi.decodeInput(map['engine'], pulumi.decodeString));
  }
}
