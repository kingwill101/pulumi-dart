// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResiliencyPolicyPolicyRegion({
  /// Recovery Point Objective (RPO) as a Go duration.
  final pulumi.Input<String?>? rpo,

  /// Recovery Time Objective (RTO) as a Go duration.
  final pulumi.Input<String?>? rto,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'rpo': ?rpo, 'rto': ?rto};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rpo: pulumi.decodeOptionalInput(map['rpo'], pulumi.decodeString),
      rto: pulumi.decodeOptionalInput(map['rto'], pulumi.decodeString),
    );
  }
}
