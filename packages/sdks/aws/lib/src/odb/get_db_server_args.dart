// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_odb_get_db_server_get_db_server_args_doc}
/// Arguments for getDbServer.
/// {@endtemplate}
/// {@macro pulumi_odb_get_db_server_get_db_server_args_doc}
class const GetDbServerArgs({
  /// Unique identifier of the cloud vm cluster.
  required final pulumi.Input<String> cloudExadataInfrastructureId,

  /// Unique identifier of DB node associated with vm cluster.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> id,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudExadataInfrastructureId': cloudExadataInfrastructureId,
      'id': id,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudExadataInfrastructureId: pulumi.decodeInput(
        map['cloudExadataInfrastructureId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
