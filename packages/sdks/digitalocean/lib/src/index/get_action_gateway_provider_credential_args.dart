// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_action_gateway_provider_credential_get_action_gateway_provider_credential_args_doc}
/// Arguments for getActionGatewayProviderCredential.
/// {@endtemplate}
/// {@macro pulumi_index_get_action_gateway_provider_credential_get_action_gateway_provider_credential_args_doc}
class const GetActionGatewayProviderCredentialArgs({
  /// The label of the credential.
  final pulumi.Input<String?>? displayName,

  /// The ID of the provider credential.
  final pulumi.Input<String?>? id,

  /// and `displayName` - (Optional) The slug of the credential's tool provider and the credential's label. Both must be set. The label is matched ignoring case.
  final pulumi.Input<String?>? toolProvider,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'id': ?id,
      'toolProvider': ?toolProvider,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      toolProvider: pulumi.decodeOptionalInput(
        map['toolProvider'],
        pulumi.decodeString,
      ),
    );
  }
}
