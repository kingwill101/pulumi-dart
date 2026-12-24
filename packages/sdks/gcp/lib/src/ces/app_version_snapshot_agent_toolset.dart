// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotAgentToolset({
  /// (Output)
  /// The tools IDs to filter the toolset.
  final pulumi.Input<List<String>?>? toolIds,

  /// (Output)
  /// The resource name of the Toolset from which this tool is derived.
  /// Format:
  /// `projects/{project}/locations/{location}/apps/{app}/toolsets/{toolset}`
  final pulumi.Input<String?>? toolset,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'toolIds': ?toolIds, 'toolset': ?toolset};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      toolIds: pulumi.decodeOptionalInput(
        map['toolIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      toolset: pulumi.decodeOptionalInput(map['toolset'], pulumi.decodeString),
    );
  }
}
