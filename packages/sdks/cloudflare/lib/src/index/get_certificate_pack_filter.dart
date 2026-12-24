// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCertificatePackFilter({
  /// Specify the deployment environment for the certificate packs.
  /// Available values: "staging", "production".
  final pulumi.Input<String?>? deploy,

  /// Include Certificate Packs of all statuses, not just active ones.
  /// Available values: "all".
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'deploy': ?deploy, 'status': ?status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploy: pulumi.decodeOptionalInput(map['deploy'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
