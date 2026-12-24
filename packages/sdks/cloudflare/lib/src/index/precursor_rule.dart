// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PrecursorRule({
  /// An informative description of the rule.
  final pulumi.Input<String?>? description,

  /// Whether the rule is active.
  final pulumi.Input<bool?>? enabled,

  /// The filter expression that determines which requests the rule matches.
  required final pulumi.Input<String> expression,

  /// The read-only identifier that Cloudflare assigns to the rule.
  final pulumi.Input<String?>? id,

  /// Whether Precursor shows an interstitial when it takes action on a
  /// request.
  required final pulumi.Input<bool> showInterstitial,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'enabled': ?enabled,
      'expression': expression,
      'id': ?id,
      'showInterstitial': showInterstitial,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      showInterstitial: pulumi.decodeInput(
        map['showInterstitial'],
        pulumi.decodeBool,
      ),
    );
  }
}
