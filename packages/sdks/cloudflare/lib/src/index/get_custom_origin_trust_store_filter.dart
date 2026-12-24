// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCustomOriginTrustStoreFilter({
  /// Limit to the number of records returned.
  final pulumi.Input<int?>? limit,

  /// Offset the results.
  final pulumi.Input<int?>? offset,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'limit': ?limit, 'offset': ?offset};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limit: pulumi.decodeOptionalInput(map['limit'], pulumi.decodeInt),
      offset: pulumi.decodeOptionalInput(map['offset'], pulumi.decodeInt),
    );
  }
}
