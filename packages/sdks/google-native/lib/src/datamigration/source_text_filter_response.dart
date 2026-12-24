// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Filter for text-based data types like varchar.
class const SourceTextFilterResponse({
  /// Optional. The filter will match columns with length smaller than or equal to this number.
  required final pulumi.Input<String> sourceMaxLengthFilter,

  /// Optional. The filter will match columns with length greater than or equal to this number.
  required final pulumi.Input<String> sourceMinLengthFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceMaxLengthFilter': sourceMaxLengthFilter,
      'sourceMinLengthFilter': sourceMinLengthFilter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceMaxLengthFilter: pulumi.decodeInput(
        map['sourceMaxLengthFilter'],
        pulumi.decodeString,
      ),
      sourceMinLengthFilter: pulumi.decodeInput(
        map['sourceMinLengthFilter'],
        pulumi.decodeString,
      ),
    );
  }
}
