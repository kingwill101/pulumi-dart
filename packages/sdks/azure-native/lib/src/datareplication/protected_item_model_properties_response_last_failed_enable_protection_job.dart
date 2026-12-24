// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProtectedItemModelPropertiesResponseLastFailedEnableProtectionJob({
  /// Gets or sets the workflow friendly display name.
  required final pulumi.Input<String> displayName,

  /// Gets or sets end time of the workflow.
  required final pulumi.Input<String> endTime,

  /// Gets or sets workflow Id.
  required final pulumi.Input<String> id,

  /// Gets or sets workflow name.
  required final pulumi.Input<String> name,

  /// Gets or sets protection scenario name.
  required final pulumi.Input<String> scenarioName,

  /// Gets or sets start time of the workflow.
  required final pulumi.Input<String> startTime,

  /// Gets or sets workflow state.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'endTime': endTime,
      'id': id,
      'name': name,
      'scenarioName': scenarioName,
      'startTime': startTime,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      scenarioName: pulumi.decodeInput(
        map['scenarioName'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
