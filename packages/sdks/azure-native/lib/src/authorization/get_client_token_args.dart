// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_client_token_args_doc}
/// Arguments for getClientToken.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_client_token_args_doc}
class const GetClientTokenArgs({
  /// Optional authentication endpoint. Defaults to the endpoint of Azure Resource Manager.
  final pulumi.Input<String?>? endpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endpoint': ?endpoint};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
