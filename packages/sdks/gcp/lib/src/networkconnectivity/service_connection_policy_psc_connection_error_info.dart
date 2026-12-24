// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceConnectionPolicyPscConnectionErrorInfo({
  /// The logical grouping to which the "reason" belongs.
  final pulumi.Input<String?>? domain,

  /// Additional structured details about this error.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The reason of the error.
  final pulumi.Input<String?>? reason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': ?domain,
      'metadata': ?metadata,
      'reason': ?reason,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
    );
  }
}
