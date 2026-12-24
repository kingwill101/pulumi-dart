// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Action that need to performed.
class const NetworkTapRuleActionResponse({
  /// Destination Id. The ARM resource Id may be either Network To Network Interconnect or NeighborGroup.
  final pulumi.Input<String?>? destinationId,

  /// The parameter to enable or disable the timestamp.
  final pulumi.Input<String?>? isTimestampEnabled,

  /// The name of the match configuration. This is used when Goto type is provided. If Goto type is selected and no match configuration name is provided. It goes to next configuration.
  final pulumi.Input<String?>? matchConfigurationName,

  /// Truncate. 0 indicates do not truncate.
  final pulumi.Input<String?>? truncate,

  /// Type of actions that can be performed.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationId': ?destinationId,
      'isTimestampEnabled': ?isTimestampEnabled,
      'matchConfigurationName': ?matchConfigurationName,
      'truncate': ?truncate,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationId: pulumi.decodeOptionalInput(
        map['destinationId'],
        pulumi.decodeString,
      ),
      isTimestampEnabled: pulumi.decodeOptionalInput(
        map['isTimestampEnabled'],
        pulumi.decodeString,
      ),
      matchConfigurationName: pulumi.decodeOptionalInput(
        map['matchConfigurationName'],
        pulumi.decodeString,
      ),
      truncate: pulumi.decodeOptionalInput(
        map['truncate'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
