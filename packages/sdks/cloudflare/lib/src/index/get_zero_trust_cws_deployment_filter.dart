// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustCwsDeploymentFilter({
  /// Sort direction (default: asc)
  /// Available values: "asc", "desc".
  required final pulumi.Input<String> direction,

  /// Filter by deployment name (case-insensitive substring match)
  final pulumi.Input<String?>? name,

  /// Field to order results by (default: created*at)
  /// Available values: "name", "created*at", "updatedAt".
  required final pulumi.Input<String> order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': direction,
      'name': ?name,
      'order': order,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeString),
    );
  }
}
