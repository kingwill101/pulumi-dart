// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustCwsTenantStructureNodeFilter({
  /// Sort direction (default: asc)
  /// Available values: "asc", "desc".
  required final pulumi.Input<String> direction,

  /// Filter by node name (case-insensitive substring match)
  final pulumi.Input<String?>? name,

  /// Filter by exact cloud-native identifier
  final pulumi.Input<String?>? nativeId,

  /// Filter by exact node kind
  final pulumi.Input<String?>? nodeKind,

  /// Field to order results by (default: created*at)
  /// Available values: "name", "created*at", "updatedAt".
  required final pulumi.Input<String> order,

  /// Filter by exact parent native ID
  final pulumi.Input<String?>? parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': direction,
      'name': ?name,
      'nativeId': ?nativeId,
      'nodeKind': ?nodeKind,
      'order': order,
      'parent': ?parent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nativeId: pulumi.decodeOptionalInput(
        map['nativeId'],
        pulumi.decodeString,
      ),
      nodeKind: pulumi.decodeOptionalInput(
        map['nodeKind'],
        pulumi.decodeString,
      ),
      order: pulumi.decodeInput(map['order'], pulumi.decodeString),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
    );
  }
}
