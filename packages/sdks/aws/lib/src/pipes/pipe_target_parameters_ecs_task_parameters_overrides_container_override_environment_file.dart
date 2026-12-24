// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipeTargetParametersEcsTaskParametersOverridesContainerOverrideEnvironmentFile({
  /// File type to use. The only supported value is s3.
  required final pulumi.Input<String> type,

  /// ARN of the Amazon S3 object containing the environment variable file.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': type, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
