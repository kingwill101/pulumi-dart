// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAutonomousDatabaseDbToolsDetail({
  /// Compute capacity allocated to the database tool.
  required final pulumi.Input<double> computeCount,

  /// Whether the database tool is enabled.
  required final pulumi.Input<bool> isEnabled,

  /// Maximum idle time before the tool is shut down.
  required final pulumi.Input<int> maxIdleTimeInMinutes,

  /// Database tool name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeCount': computeCount,
      'isEnabled': isEnabled,
      'maxIdleTimeInMinutes': maxIdleTimeInMinutes,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeCount: pulumi.decodeInput(
        map['computeCount'],
        pulumi.decodeNumber,
      ),
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
      maxIdleTimeInMinutes: pulumi.decodeInput(
        map['maxIdleTimeInMinutes'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
