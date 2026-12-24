// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrontdoorBatchRuleSetRuleActionsUrlRewrite({
  /// The destination path to use in the rewrite.
  required final pulumi.Input<String> destinationPath,

  /// Whether to append the remaining path after the source pattern to the new destination path. Defaults to `false`.
  final pulumi.Input<bool?>? preserveUnmatchedPathEnabled,

  /// The source pattern in the URL path to replace.
  required final pulumi.Input<String> sourcePattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationPath': destinationPath,
      'preserveUnmatchedPathEnabled': ?preserveUnmatchedPathEnabled,
      'sourcePattern': sourcePattern,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationPath: pulumi.decodeInput(
        map['destinationPath'],
        pulumi.decodeString,
      ),
      preserveUnmatchedPathEnabled: pulumi.decodeOptionalInput(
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
