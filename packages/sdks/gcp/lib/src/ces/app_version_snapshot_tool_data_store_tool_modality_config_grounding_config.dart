// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotToolDataStoreToolModalityConfigGroundingConfig({
  /// (Output)
  /// Whether summarization is disabled.
  final pulumi.Input<bool?>? disabled,

  /// (Output)
  /// The groundedness threshold of the answer based on the retrieved sources.
  /// The value has a configurable range of [1, 5]. The level is used to
  /// threshold the groundedness of the answer, meaning that all responses with
  /// a groundedness score below the threshold will fall back to returning
  /// relevant snippets only.
  /// For example, a level of 3 means that the groundedness score must be
  /// 3 or higher for the response to be returned.
  final pulumi.Input<double?>? groundingLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabled': ?disabled,
      'groundingLevel': ?groundingLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      groundingLevel: pulumi.decodeOptionalInput(
        map['groundingLevel'],
        pulumi.decodeNumber,
      ),
    );
  }
}
