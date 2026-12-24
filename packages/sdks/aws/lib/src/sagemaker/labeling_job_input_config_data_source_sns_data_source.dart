// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LabelingJobInputConfigDataSourceSnsDataSource({
  /// SNS input topic ARN.
  required final pulumi.Input<String> snsTopicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'snsTopicArn': snsTopicArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      snsTopicArn: pulumi.decodeInput(map['snsTopicArn'], pulumi.decodeString),
    );
  }
}
