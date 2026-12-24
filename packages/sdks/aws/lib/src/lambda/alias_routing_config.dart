// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AliasRoutingConfig({
  /// Map that defines the proportion of events that should be sent to different versions of a Lambda function.
  final pulumi.Input<Map<String, double>?>? additionalVersionWeights,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalVersionWeights': ?additionalVersionWeights,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalVersionWeights: pulumi.decodeOptionalInput(
        map['additionalVersionWeights'],
        (value) => pulumi.decodeMap(value, pulumi.decodeNumber),
      ),
    );
  }
}
