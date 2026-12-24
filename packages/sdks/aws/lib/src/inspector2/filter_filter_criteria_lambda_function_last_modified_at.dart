// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FilterFilterCriteriaLambdaFunctionLastModifiedAt({
  /// (Required) The end of the port range, inclusive.
  final pulumi.Input<String?>? endInclusive,

  /// (Optional) Start of the date range in RFC 3339 format, inclusive. Set the timezone to UTC.
  final pulumi.Input<String?>? startInclusive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endInclusive': ?endInclusive,
      'startInclusive': ?startInclusive,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endInclusive: pulumi.decodeOptionalInput(
        map['endInclusive'],
        pulumi.decodeString,
      ),
      startInclusive: pulumi.decodeOptionalInput(
        map['startInclusive'],
        pulumi.decodeString,
      ),
    );
  }
}
