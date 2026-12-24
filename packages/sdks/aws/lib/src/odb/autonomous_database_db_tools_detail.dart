// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutonomousDatabaseDbToolsDetail({
  /// Compute capacity allocated to the database tool.
  final pulumi.Input<double?>? computeCount,

  /// Whether the database tool is enabled.
  final pulumi.Input<bool?>? isEnabled,

  /// Maximum idle time before the tool is shut down.
  final pulumi.Input<int?>? maxIdleTimeInMinutes,

  /// Database tool name.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeCount': ?computeCount,
      'isEnabled': ?isEnabled,
      'maxIdleTimeInMinutes': ?maxIdleTimeInMinutes,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeCount: pulumi.decodeOptionalInput(
        map['computeCount'],
        pulumi.decodeNumber,
      ),
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
      maxIdleTimeInMinutes: pulumi.decodeOptionalInput(
        map['maxIdleTimeInMinutes'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
