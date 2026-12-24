// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_application_identifier_uri_application_identifier_uri_args_doc}
/// The set of arguments for ApplicationIdentifierUri.
/// {@endtemplate}
/// {@macro pulumi_index_application_identifier_uri_application_identifier_uri_args_doc}
class const ApplicationIdentifierUriArgs({
  /// The resource ID of the application registration. Changing this forces a new resource to be created.
  required final pulumi.Input<String> applicationId,

  /// The user-defined URI that uniquely identifies an application within its Azure AD tenant, or within a verified custom domain if the application is multi-tenant. Changing this forces a new resource to be created.
  required final pulumi.Input<String> identifierUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'identifierUri': identifierUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      identifierUri: pulumi.decodeInput(
        map['identifierUri'],
        pulumi.decodeString,
      ),
    );
  }
}
