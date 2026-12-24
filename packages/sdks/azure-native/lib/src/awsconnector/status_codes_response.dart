// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of StatusCodes
class const StatusCodesResponse({
  /// The items (status codes) for an origin group.
  final pulumi.Input<List<int>?>? items,

  /// The number of status codes.
  final pulumi.Input<int?>? quantity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'items': ?items, 'quantity': ?quantity};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      items: pulumi.decodeOptionalInput(
        map['items'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      quantity: pulumi.decodeOptionalInput(map['quantity'], pulumi.decodeInt),
    );
  }
}
