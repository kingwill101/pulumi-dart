// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata of the list
class const ConfluentListMetadataResponse({
  /// First page of the list
  final pulumi.Input<String?>? first,

  /// Last page of the list
  final pulumi.Input<String?>? last,

  /// Next page of the list
  final pulumi.Input<String?>? next,

  /// Previous page of the list
  final pulumi.Input<String?>? prev,

  /// Total size of the list
  final pulumi.Input<int?>? totalSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'first': ?first,
      'last': ?last,
      'next': ?next,
      'prev': ?prev,
      'totalSize': ?totalSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      first: pulumi.decodeOptionalInput(map['first'], pulumi.decodeString),
      last: pulumi.decodeOptionalInput(map['last'], pulumi.decodeString),
      next: pulumi.decodeOptionalInput(map['next'], pulumi.decodeString),
      prev: pulumi.decodeOptionalInput(map['prev'], pulumi.decodeString),
      totalSize: pulumi.decodeOptionalInput(map['totalSize'], pulumi.decodeInt),
    );
  }
}
