// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFrontdoorBatchRuleSetRuleActionUrlRewrite({
  /// The destination path for the rewrite action.
  required final pulumi.Input<String> destinationPath,

  /// Whether to preserve the unmatched part of the path.
  required final pulumi.Input<bool> preserveUnmatchedPathEnabled,

  /// The source pattern for the rewrite action.
  required final pulumi.Input<String> sourcePattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationPath': destinationPath,
      'preserveUnmatchedPathEnabled': preserveUnmatchedPathEnabled,
      'sourcePattern': sourcePattern,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationPath: pulumi.decodeInput(
        map['destinationPath'],
        pulumi.decodeString,
      ),
      preserveUnmatchedPathEnabled: pulumi.decodeInput(
        map['preserveUnmatchedPathEnabled'],
        pulumi.decodeBool,
      ),
      sourcePattern: pulumi.decodeInput(
        map['sourcePattern'],
        pulumi.decodeString,
      ),
    );
  }
}
