// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_server_type_get_server_type_args_doc}
/// Arguments for getServerType.
/// {@endtemplate}
/// {@macro pulumi_index_get_server_type_get_server_type_args_doc}
class const GetServerTypeArgs({
  /// ID of the Server Type.
  final pulumi.Input<int?>? id,

  /// Name of the Server Type.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
