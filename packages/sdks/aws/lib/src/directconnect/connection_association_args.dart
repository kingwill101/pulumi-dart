// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_directconnect_connection_association_connection_association_args_doc}
/// The set of arguments for ConnectionAssociation.
/// {@endtemplate}
/// {@macro pulumi_directconnect_connection_association_connection_association_args_doc}
class const ConnectionAssociationArgs({
  /// The ID of the connection.
  required final pulumi.Input<String> connectionId,

  /// The ID of the LAG with which to associate the connection.
  required final pulumi.Input<String> lagId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionId': connectionId,
      'lagId': lagId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionId: pulumi.decodeInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      lagId: pulumi.decodeInput(map['lagId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
