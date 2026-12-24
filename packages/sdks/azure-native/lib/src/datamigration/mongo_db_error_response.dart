// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes an error or warning that occurred during a MongoDB migration
class const MongoDbErrorResponse({
  /// The non-localized, machine-readable code that describes the error or warning
  final pulumi.Input<String?>? code,

  /// The number of times the error or warning has occurred
  final pulumi.Input<int?>? count,

  /// The localized, human-readable message that describes the error or warning
  final pulumi.Input<String?>? message,

  /// The type of error or warning
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': ?code,
      'count': ?count,
      'message': ?message,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
