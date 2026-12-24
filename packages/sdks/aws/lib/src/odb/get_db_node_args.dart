// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_odb_get_db_node_get_db_node_args_doc}
/// Arguments for getDbNode.
/// {@endtemplate}
/// {@macro pulumi_odb_get_db_node_get_db_node_args_doc}
class const GetDbNodeArgs({
  /// Unique identifier of the cloud vm cluster.
  required final pulumi.Input<String> cloudVmClusterId,

  /// Unique identifier of DB node associated with vm cluster.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> id,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudVmClusterId': cloudVmClusterId,
      'id': id,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudVmClusterId: pulumi.decodeInput(
        map['cloudVmClusterId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
