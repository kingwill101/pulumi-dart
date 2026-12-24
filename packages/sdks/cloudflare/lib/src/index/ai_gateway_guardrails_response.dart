// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiGatewayGuardrailsResponse({
  /// Available values: "FLAG", "BLOCK".
  final pulumi.Input<String?>? p1,

  /// Available values: "FLAG", "BLOCK".
  final pulumi.Input<String?>? s1,

  /// Available values: "FLAG", "BLOCK".
  final pulumi.Input<String?>? s10,

  /// Available values: "FLAG", "BLOCK".
  final pulumi.Input<String?>? s11,

  /// Available values: "FLAG", "BLOCK".
  final pulumi.Input<String?>? s12,

  /// Available values: "FLAG", "BLOCK".
  final pulumi.Input<String?>? s13,

  /// Available values: "FLAG", "BLOCK".
  final pulumi.Input<String?>? s14,

  /// Available values: "FLAG", "BLOCK".
  final pulumi.Input<String?>? s2,

  /// Available values: "FLAG", "BLOCK".
  final pulumi.Input<String?>? s3,

  /// Available values: "FLAG", "BLOCK".
  final pulumi.Input<String?>? s4,

  /// Available values: "FLAG", "BLOCK".
  final pulumi.Input<String?>? s5,

  /// Available values: "FLAG", "BLOCK".
  final pulumi.Input<String?>? s6,

  /// Available values: "FLAG", "BLOCK".
  final pulumi.Input<String?>? s7,

  /// Available values: "FLAG", "BLOCK".
  final pulumi.Input<String?>? s8,

  /// Available values: "FLAG", "BLOCK".
  final pulumi.Input<String?>? s9,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'p1': ?p1,
      's1': ?s1,
      's10': ?s10,
      's11': ?s11,
      's12': ?s12,
      's13': ?s13,
      's14': ?s14,
      's2': ?s2,
      's3': ?s3,
      's4': ?s4,
      's5': ?s5,
      's6': ?s6,
      's7': ?s7,
      's8': ?s8,
      's9': ?s9,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      p1: pulumi.decodeOptionalInput(map['p1'], pulumi.decodeString),
      s1: pulumi.decodeOptionalInput(map['s1'], pulumi.decodeString),
      s10: pulumi.decodeOptionalInput(map['s10'], pulumi.decodeString),
      s11: pulumi.decodeOptionalInput(map['s11'], pulumi.decodeString),
      s12: pulumi.decodeOptionalInput(map['s12'], pulumi.decodeString),
      s13: pulumi.decodeOptionalInput(map['s13'], pulumi.decodeString),
      s14: pulumi.decodeOptionalInput(map['s14'], pulumi.decodeString),
      s2: pulumi.decodeOptionalInput(map['s2'], pulumi.decodeString),
      s3: pulumi.decodeOptionalInput(map['s3'], pulumi.decodeString),
      s4: pulumi.decodeOptionalInput(map['s4'], pulumi.decodeString),
      s5: pulumi.decodeOptionalInput(map['s5'], pulumi.decodeString),
      s6: pulumi.decodeOptionalInput(map['s6'], pulumi.decodeString),
      s7: pulumi.decodeOptionalInput(map['s7'], pulumi.decodeString),
      s8: pulumi.decodeOptionalInput(map['s8'], pulumi.decodeString),
      s9: pulumi.decodeOptionalInput(map['s9'], pulumi.decodeString),
    );
  }
}
