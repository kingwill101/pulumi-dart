// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_application_redirect_uris_application_redirect_uris_args_doc}
/// The set of arguments for ApplicationRedirectUris.
/// {@endtemplate}
/// {@macro pulumi_index_application_redirect_uris_application_redirect_uris_args_doc}
class const ApplicationRedirectUrisArgs({
  /// The resource ID of the application registration. Changing this forces a new resource to be created.
  required final pulumi.Input<String> applicationId,

  /// A set of redirect URIs to assign to the application.
  required final pulumi.Input<List<String>> redirectUris,

  /// The type of redirect URIs to manage. Must be one of: `PublicClient`, `SPA`, or `Web`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'redirectUris': redirectUris,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      redirectUris: pulumi.decodeInput(
        map['redirectUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
