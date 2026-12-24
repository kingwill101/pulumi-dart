// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AwsLogSourceSource({
  /// Specify the AWS account information where you want to enable Security Lake.
  /// If not specified, uses all accounts included in the Security Lake.
  final pulumi.Input<List<String>?>? accounts,

  /// Specify the Regions where you want to enable Security Lake.
  required final pulumi.Input<List<String>> regions,

  /// The name for a AWS source. This must be a Regionally unique value. Valid values: `ROUTE53`, `VPC_FLOW`, `SH_FINDINGS`, `CLOUD_TRAIL_MGMT`, `LAMBDA_EXECUTION`, `S3_DATA`, `EKS_AUDIT`, `WAF`.
  required final pulumi.Input<String> sourceName,

  /// The version for a AWS source.
  /// If not specified, the version will be the default.
  /// This must be a Regionally unique value.
  final pulumi.Input<String?>? sourceVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accounts': ?accounts,
      'regions': regions,
      'sourceName': sourceName,
      'sourceVersion': ?sourceVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accounts: pulumi.decodeOptionalInput(
        map['accounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      regions: pulumi.decodeInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceName: pulumi.decodeInput(map['sourceName'], pulumi.decodeString),
      sourceVersion: pulumi.decodeOptionalInput(
        map['sourceVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
