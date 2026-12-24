// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrontdoorRuleActionsUrlRewriteAction({
  /// The destination path to use in the rewrite. The destination path overwrites the source pattern.
  required final pulumi.Input<String> destination,

  /// Append the remaining path after the source pattern to the new destination path? Possible values `true` or `false`. Defaults to `false`.
  final pulumi.Input<bool?>? preserveUnmatchedPath,

  /// The source pattern in the URL path to replace. This uses prefix-based matching. For example, to match all URL paths use a forward slash `"/"` as the source pattern value.
  required final pulumi.Input<String> sourcePattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination': destination,
      'preserveUnmatchedPath': ?preserveUnmatchedPath,
      'sourcePattern': sourcePattern,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeInput(map['destination'], pulumi.decodeString),
      preserveUnmatchedPath: pulumi.decodeOptionalInput(
        map['preserveUnmatchedPath'],
        pulumi.decodeBool,
      ),
      sourcePattern: pulumi.decodeInput(
        map['sourcePattern'],
        pulumi.decodeString,
      ),
    );
  }
}
