// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustAccessApplicationScimConfigMappingOperations({
  /// Whether or not this mapping applies to create (POST) operations.
  final pulumi.Input<bool?>? create,

  /// Whether or not this mapping applies to DELETE operations.
  final pulumi.Input<bool?>? delete,

  /// Whether or not this mapping applies to update (PATCH/PUT) operations.
  final pulumi.Input<bool?>? update,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'create': ?create,
      'delete': ?delete,
      'update': ?update,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      create: pulumi.decodeOptionalInput(map['create'], pulumi.decodeBool),
      delete: pulumi.decodeOptionalInput(map['delete'], pulumi.decodeBool),
      update: pulumi.decodeOptionalInput(map['update'], pulumi.decodeBool),
    );
  }
}
