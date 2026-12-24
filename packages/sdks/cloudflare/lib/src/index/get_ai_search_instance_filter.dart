// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAiSearchInstanceFilter({
  /// Return only instances with this exact Search for Agents hostname (case-insensitive).
  final pulumi.Input<String?>? hostname,

  /// Field to order results by.
  /// Available values: "createdAt".
  required final pulumi.Input<String> orderBy,

  /// Order direction.
  /// Available values: "asc", "desc".
  required final pulumi.Input<String> orderByDirection,

  /// Filter instances whose id contains this string (case-insensitive).
  final pulumi.Input<String?>? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostname': ?hostname,
      'orderBy': orderBy,
      'orderByDirection': orderByDirection,
      'search': ?search,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      orderBy: pulumi.decodeInput(map['orderBy'], pulumi.decodeString),
      orderByDirection: pulumi.decodeInput(
        map['orderByDirection'],
        pulumi.decodeString,
      ),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
    );
  }
}
