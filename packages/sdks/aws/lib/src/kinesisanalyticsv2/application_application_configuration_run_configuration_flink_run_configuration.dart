// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationApplicationConfigurationRunConfigurationFlinkRunConfiguration({
  /// Whether the runtime is allowed to skip a state that cannot be mapped to the new program when restoring from a snapshot. Default is `false`.
  final pulumi.Input<bool?>? allowNonRestoredState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowNonRestoredState': ?allowNonRestoredState};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowNonRestoredState: pulumi.decodeOptionalInput(
        map['allowNonRestoredState'],
        pulumi.decodeBool,
      ),
    );
  }
}
