// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of DataResource
class const DataResourceResponse({
  /// The resource type in which you want to log data events. You can specify AWS::S3::Object or AWS::Lambda::Function resources.
  final pulumi.Input<String?>? type,

  /// An array of Amazon Resource Name (ARN) strings or partial ARN strings for the specified objects.
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': ?type, 'values': ?values};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
