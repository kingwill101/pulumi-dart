// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultScimConfigMappingOperations({
  /// Whether or not this mapping applies to create (POST) operations.
  required final pulumi.Input<bool> create,

  /// Whether or not this mapping applies to DELETE operations.
  required final pulumi.Input<bool> delete,

  /// Whether or not this mapping applies to update (PATCH/PUT) operations.
  required final pulumi.Input<bool> update,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'create': create,
      'delete': delete,
      'update': update,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      create: pulumi.decodeInput(map['create'], pulumi.decodeBool),
      delete: pulumi.decodeInput(map['delete'], pulumi.decodeBool),
      update: pulumi.decodeInput(map['update'], pulumi.decodeBool),
    );
  }
}
