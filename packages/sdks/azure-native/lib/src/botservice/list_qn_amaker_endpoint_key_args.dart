// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_botservice_list_qn_amaker_endpoint_key_args_doc}
/// Arguments for listQnAMakerEndpointKey.
/// {@endtemplate}
/// {@macro pulumi_botservice_list_qn_amaker_endpoint_key_args_doc}
class const ListQnAMakerEndpointKeyArgs({
  /// Subscription key which provides access to this API.
  final pulumi.Input<String?>? authkey,

  /// the host name of the QnA Maker endpoint
  final pulumi.Input<String?>? hostname,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'authkey': ?authkey, 'hostname': ?hostname};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authkey: pulumi.decodeOptionalInput(map['authkey'], pulumi.decodeString),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
    );
  }
}
