// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExperimentSelector({
  /// A list of Chaos Studio Target IDs that should be part of this Selector.
  required final pulumi.Input<List<String>> chaosStudioTargetIds,

  /// The name of this Selector.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chaosStudioTargetIds': chaosStudioTargetIds,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chaosStudioTargetIds: pulumi.decodeInput(
        map['chaosStudioTargetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
