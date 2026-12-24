// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotAppAudioProcessingConfigBargeInConfig({
  /// (Output)
  /// If enabled, the agent will adapt its next response based on the assumption
  /// that the user hasn't heard the full preceding agent message.
  /// This should not be used in scenarios where agent responses are displayed
  /// visually.
  final pulumi.Input<bool?>? bargeInAwareness,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bargeInAwareness': ?bargeInAwareness};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bargeInAwareness: pulumi.decodeOptionalInput(
        map['bargeInAwareness'],
        pulumi.decodeBool,
      ),
    );
  }
}
