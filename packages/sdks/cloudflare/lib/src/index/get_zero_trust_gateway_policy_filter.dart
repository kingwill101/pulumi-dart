// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustGatewayPolicyFilter({
  /// Sort direction. When `orderBy` is omitted, this controls the direction
  /// of the existing precedence ordering. Shared rules remain first in either
  /// direction. Accepted values are `asc` and `desc`.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Filter the returned rules by one or more `field:value` pairs. Repeat the
  /// parameter to combine filters with logical AND.
  final pulumi.Input<List<String>?>? filters,

  /// Field to sort the returned rules by. Supported values are `name`,
  /// `createdAt`, `updatedAt`, and `precedence`.
  /// Available values: "name", "createdAt", "updatedAt", "precedence".
  final pulumi.Input<String?>? orderBy,

  /// Case-insensitive substring search across rule name and description.
  final pulumi.Input<String?>? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': ?direction,
      'filters': ?filters,
      'orderBy': ?orderBy,
      'search': ?search,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      orderBy: pulumi.decodeOptionalInput(map['orderBy'], pulumi.decodeString),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
    );
  }
}
