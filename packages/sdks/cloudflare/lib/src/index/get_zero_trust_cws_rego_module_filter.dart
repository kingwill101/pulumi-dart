// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustCwsRegoModuleFilter({
  /// Sort direction (default: asc)
  /// Available values: "asc", "desc".
  required final pulumi.Input<String> direction,

  /// Filter by Rego module name (case-insensitive substring match)
  final pulumi.Input<String?>? name,

  /// Field to order results by (default: created*at)
  /// Available values: "name", "created*at", "updatedAt".
  required final pulumi.Input<String> order,

  /// Filter by package path (case-sensitive literal substring match)
  final pulumi.Input<String?>? packagePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': direction,
      'name': ?name,
      'order': order,
      'packagePath': ?packagePath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeString),
      packagePath: pulumi.decodeOptionalInput(
        map['packagePath'],
        pulumi.decodeString,
      ),
    );
  }
}
