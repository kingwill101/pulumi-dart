// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkconnectivity_v1_get_service_connection_token_args_doc}
/// Arguments for getServiceConnectionToken.
/// {@endtemplate}
/// {@macro pulumi_networkconnectivity_v1_get_service_connection_token_args_doc}
class const GetServiceConnectionTokenArgs({
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> serviceConnectionTokenId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'serviceConnectionTokenId': serviceConnectionTokenId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serviceConnectionTokenId: pulumi.decodeInput(
        map['serviceConnectionTokenId'],
        pulumi.decodeString,
      ),
    );
  }
}
