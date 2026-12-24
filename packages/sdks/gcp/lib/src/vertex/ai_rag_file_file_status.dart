// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiRagFileFileStatus({
  /// (Output)
  /// Only populated when the state is ERROR.
  final pulumi.Input<String?>? errorStatus,

  /// (Output)
  /// RagFile state.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'errorStatus': ?errorStatus, 'state': ?state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorStatus: pulumi.decodeOptionalInput(
        map['errorStatus'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
