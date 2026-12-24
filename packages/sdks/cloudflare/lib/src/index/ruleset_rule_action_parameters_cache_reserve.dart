// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RulesetRuleActionParametersCacheReserve({
  /// Whether Cache Reserve is enabled. If this is true and a request meets eligibility criteria, Cloudflare will write the resource to Cache Reserve.
  required final pulumi.Input<bool> eligible,

  /// The minimum file size eligible for storage in Cache Reserve.
  final pulumi.Input<int?>? minimumFileSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eligible': eligible,
      'minimumFileSize': ?minimumFileSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eligible: pulumi.decodeInput(map['eligible'], pulumi.decodeBool),
      minimumFileSize: pulumi.decodeOptionalInput(
        map['minimumFileSize'],
        pulumi.decodeInt,
      ),
    );
  }
}
