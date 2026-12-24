// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScraperDestinationCloudwatch({
  /// ARN of the CloudWatch dataset. Use `arn:aws:cloudwatch:{region}:{account}:dataset/default` for the default dataset.
  required final pulumi.Input<String> datasetArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'datasetArn': datasetArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetArn: pulumi.decodeInput(map['datasetArn'], pulumi.decodeString),
    );
  }
}
