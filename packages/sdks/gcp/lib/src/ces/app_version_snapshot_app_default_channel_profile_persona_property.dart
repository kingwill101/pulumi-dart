// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotAppDefaultChannelProfilePersonaProperty({
  /// (Output)
  /// The persona of the channel.
  /// Possible values:
  /// UNKNOWN
  /// CONCISE
  /// CHATTY
  final pulumi.Input<String?>? persona,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'persona': ?persona};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      persona: pulumi.decodeOptionalInput(map['persona'], pulumi.decodeString),
    );
  }
}
