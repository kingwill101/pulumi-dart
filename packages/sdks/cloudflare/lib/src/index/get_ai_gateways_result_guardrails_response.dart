// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAiGatewaysResultGuardrailsResponse({
  /// Available values: "FLAG", "BLOCK".
  required final pulumi.Input<String> p1,

  /// Available values: "FLAG", "BLOCK".
  required final pulumi.Input<String> s1,

  /// Available values: "FLAG", "BLOCK".
  required final pulumi.Input<String> s10,

  /// Available values: "FLAG", "BLOCK".
  required final pulumi.Input<String> s11,

  /// Available values: "FLAG", "BLOCK".
  required final pulumi.Input<String> s12,

  /// Available values: "FLAG", "BLOCK".
  required final pulumi.Input<String> s13,

  /// Available values: "FLAG", "BLOCK".
  required final pulumi.Input<String> s14,

  /// Available values: "FLAG", "BLOCK".
  required final pulumi.Input<String> s2,

  /// Available values: "FLAG", "BLOCK".
  required final pulumi.Input<String> s3,

  /// Available values: "FLAG", "BLOCK".
  required final pulumi.Input<String> s4,

  /// Available values: "FLAG", "BLOCK".
  required final pulumi.Input<String> s5,

  /// Available values: "FLAG", "BLOCK".
  required final pulumi.Input<String> s6,

  /// Available values: "FLAG", "BLOCK".
  required final pulumi.Input<String> s7,

  /// Available values: "FLAG", "BLOCK".
  required final pulumi.Input<String> s8,

  /// Available values: "FLAG", "BLOCK".
  required final pulumi.Input<String> s9,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'p1': p1,
      's1': s1,
      's10': s10,
      's11': s11,
      's12': s12,
      's13': s13,
      's14': s14,
      's2': s2,
      's3': s3,
      's4': s4,
      's5': s5,
      's6': s6,
      's7': s7,
      's8': s8,
      's9': s9,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      p1: pulumi.decodeInput(map['p1'], pulumi.decodeString),
      s1: pulumi.decodeInput(map['s1'], pulumi.decodeString),
      s10: pulumi.decodeInput(map['s10'], pulumi.decodeString),
      s11: pulumi.decodeInput(map['s11'], pulumi.decodeString),
      s12: pulumi.decodeInput(map['s12'], pulumi.decodeString),
      s13: pulumi.decodeInput(map['s13'], pulumi.decodeString),
      s14: pulumi.decodeInput(map['s14'], pulumi.decodeString),
      s2: pulumi.decodeInput(map['s2'], pulumi.decodeString),
      s3: pulumi.decodeInput(map['s3'], pulumi.decodeString),
      s4: pulumi.decodeInput(map['s4'], pulumi.decodeString),
      s5: pulumi.decodeInput(map['s5'], pulumi.decodeString),
      s6: pulumi.decodeInput(map['s6'], pulumi.decodeString),
      s7: pulumi.decodeInput(map['s7'], pulumi.decodeString),
      s8: pulumi.decodeInput(map['s8'], pulumi.decodeString),
      s9: pulumi.decodeInput(map['s9'], pulumi.decodeString),
    );
  }
}
