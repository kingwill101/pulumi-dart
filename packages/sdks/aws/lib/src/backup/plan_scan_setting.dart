// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlanScanSetting({
  /// Malware scanner to use for the scan setting. Currently only `GUARDDUTY` is supported.
  required final pulumi.Input<String> malwareScanner,

  /// List of resource types to apply the scan setting to. Valid values are `EBS`, `EC2`, `S3` and `ALL`.
  required final pulumi.Input<List<String>> resourceTypes,

  /// ARN of the IAM role that AWS Backup uses to scan resources. See [the AWS documentation](https://docs.aws.amazon.com/guardduty/latest/ug/malware-protection-backup-iam-permissions.html) for details.
  required final pulumi.Input<String> scannerRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'malwareScanner': malwareScanner,
      'resourceTypes': resourceTypes,
      'scannerRoleArn': scannerRoleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      malwareScanner: pulumi.decodeInput(
        map['malwareScanner'],
        pulumi.decodeString,
      ),
      resourceTypes: pulumi.decodeInput(
        map['resourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scannerRoleArn: pulumi.decodeInput(
        map['scannerRoleArn'],
        pulumi.decodeString,
      ),
    );
  }
}
