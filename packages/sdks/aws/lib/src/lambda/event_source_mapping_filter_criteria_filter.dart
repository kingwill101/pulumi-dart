// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventSourceMappingFilterCriteriaFilter({
  /// Filter pattern up to 4096 characters. See [Filter Rule Syntax](https://docs.aws.amazon.com/lambda/latest/dg/invocation-eventfiltering.html#filtering-syntax).
  final pulumi.Input<String?>? pattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pattern': ?pattern};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pattern: pulumi.decodeOptionalInput(map['pattern'], pulumi.decodeString),
    );
  }
}
