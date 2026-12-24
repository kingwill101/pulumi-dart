// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_providerhub_get_authorized_application_args_doc}
/// Arguments for getAuthorizedApplication.
/// {@endtemplate}
/// {@macro pulumi_providerhub_get_authorized_application_args_doc}
class const GetAuthorizedApplicationArgs({
  /// The application ID.
  required final pulumi.Input<String> applicationId,

  /// The name of the resource provider hosted within ProviderHub.
  required final pulumi.Input<String> providerNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'providerNamespace': providerNamespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      providerNamespace: pulumi.decodeInput(
        map['providerNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
