// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentToolset({
  /// The tools IDs to filter the toolset.
  final pulumi.Input<List<String>?>? toolIds,

  /// The resource name of the toolset.
  /// Format:
  /// `projects/{project}/locations/{location}/apps/{app}/toolsets/{toolset}`
  required final pulumi.Input<String> toolset,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'toolIds': ?toolIds, 'toolset': toolset};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      toolIds: pulumi.decodeOptionalInput(
        map['toolIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      toolset: pulumi.decodeInput(map['toolset'], pulumi.decodeString),
    );
  }
}
