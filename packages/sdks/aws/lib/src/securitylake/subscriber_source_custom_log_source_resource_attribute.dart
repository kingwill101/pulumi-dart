// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SubscriberSourceCustomLogSourceResourceAttribute({
  /// The ARN of the AWS Glue crawler.
  required final pulumi.Input<String> crawlerArn,

  /// The ARN of the AWS Glue database where results are written.
  required final pulumi.Input<String> databaseArn,

  /// The ARN of the AWS Glue table.
  required final pulumi.Input<String> tableArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crawlerArn': crawlerArn,
      'databaseArn': databaseArn,
      'tableArn': tableArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crawlerArn: pulumi.decodeInput(map['crawlerArn'], pulumi.decodeString),
      databaseArn: pulumi.decodeInput(map['databaseArn'], pulumi.decodeString),
      tableArn: pulumi.decodeInput(map['tableArn'], pulumi.decodeString),
    );
  }
}
