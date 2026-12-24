// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The JSON object that represents the range for http status codes
class const HttpErrorRangeParametersResponse({
  /// The inclusive start of the http status code range.
  final pulumi.Input<int?>? begin,

  /// The inclusive end of the http status code range.
  final pulumi.Input<int?>? end,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'begin': ?begin, 'end': ?end};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      begin: pulumi.decodeOptionalInput(map['begin'], pulumi.decodeInt),
      end: pulumi.decodeOptionalInput(map['end'], pulumi.decodeInt),
    );
  }
}
