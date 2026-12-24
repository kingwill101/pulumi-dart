// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointGlobalDeliveryRuleUrlRewriteAction({
  /// This value must start with a `/` and can't be longer than 260 characters.
  required final pulumi.Input<String> destination,

  /// Whether preserve an unmatched path. Defaults to `true`.
  final pulumi.Input<bool?>? preserveUnmatchedPath,

  /// This value must start with a `/` and can't be longer than 260 characters.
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
