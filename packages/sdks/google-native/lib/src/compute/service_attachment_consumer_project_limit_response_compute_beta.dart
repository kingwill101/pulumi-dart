// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceAttachmentConsumerProjectLimitResponseComputeBeta({
  /// The value of the limit to set.
  required final pulumi.Input<int> connectionLimit,

  /// The network URL for the network to set the limit for.
  required final pulumi.Input<String> networkUrl,

  /// The project id or number for the project to set the limit for.
  required final pulumi.Input<String> projectIdOrNum,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionLimit': connectionLimit,
      'networkUrl': networkUrl,
      'projectIdOrNum': projectIdOrNum,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionLimit: pulumi.decodeInput(
        map['connectionLimit'],
        pulumi.decodeInt,
      ),
      networkUrl: pulumi.decodeInput(map['networkUrl'], pulumi.decodeString),
      projectIdOrNum: pulumi.decodeInput(
        map['projectIdOrNum'],
        pulumi.decodeString,
      ),
    );
  }
}
