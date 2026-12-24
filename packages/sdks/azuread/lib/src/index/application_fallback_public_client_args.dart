// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_application_fallback_public_client_application_fallback_public_client_args_doc}
/// The set of arguments for ApplicationFallbackPublicClient.
/// {@endtemplate}
/// {@macro pulumi_index_application_fallback_public_client_application_fallback_public_client_args_doc}
class const ApplicationFallbackPublicClientArgs({
  /// The resource ID of the application registration. Changing this forces a new resource to be created.
  required final pulumi.Input<String> applicationId,

  /// Whether to enable the application as a fallback public client.
  ///
  /// &gt; Some configurations may require the Fallback Public Client setting to be `null`, for this case simply destroy this resource (or don't use it)
  final pulumi.Input<bool?>? enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'enabled': ?enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
