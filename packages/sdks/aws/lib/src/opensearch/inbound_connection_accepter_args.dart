// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_opensearch_inbound_connection_accepter_inbound_connection_accepter_args_doc}
/// The set of arguments for InboundConnectionAccepter.
/// {@endtemplate}
/// {@macro pulumi_opensearch_inbound_connection_accepter_inbound_connection_accepter_args_doc}
class const InboundConnectionAccepterArgs({
  /// ID of the connection to accept.
  required final pulumi.Input<String> connectionId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'connectionId': connectionId, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionId: pulumi.decodeInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
