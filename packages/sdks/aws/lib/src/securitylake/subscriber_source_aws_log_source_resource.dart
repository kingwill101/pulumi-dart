// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SubscriberSourceAwsLogSourceResource({
  /// The name for a AWS source. This must be a Regionally unique value. Valid values: `ROUTE53`, `VPC_FLOW`, `SH_FINDINGS`, `CLOUD_TRAIL_MGMT`, `LAMBDA_EXECUTION`, `S3_DATA`, `EKS_AUDIT` and `WAF`.
  required final pulumi.Input<String> sourceName,

  /// The version for a AWS source. This must be a Regionally unique value.
  final pulumi.Input<String?>? sourceVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceName': sourceName,
      'sourceVersion': ?sourceVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceName: pulumi.decodeInput(map['sourceName'], pulumi.decodeString),
      sourceVersion: pulumi.decodeOptionalInput(
        map['sourceVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
