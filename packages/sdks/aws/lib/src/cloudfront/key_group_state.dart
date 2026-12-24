// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering KeyGroup resources.
class const KeyGroupState({
  /// A comment to describe the key group..
  final pulumi.Input<String?>? comment,

  /// The identifier for this version of the key group.
  final pulumi.Input<String?>? etag,

  /// A list of the identifiers of the public keys in the key group.
  final pulumi.Input<List<String>?>? items,

  /// A name to identify the key group.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment,
      'etag': ?etag,
      'items': ?items,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      items: pulumi.decodeOptionalInput(
        map['items'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
