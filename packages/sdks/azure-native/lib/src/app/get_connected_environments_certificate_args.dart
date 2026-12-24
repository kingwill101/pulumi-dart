// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_app_get_connected_environments_certificate_args_doc}
/// Arguments for getConnectedEnvironmentsCertificate.
/// {@endtemplate}
/// {@macro pulumi_app_get_connected_environments_certificate_args_doc}
class const GetConnectedEnvironmentsCertificateArgs({
  /// Name of the Certificate.
  required final pulumi.Input<String> certificateName,

  /// Name of the Connected Environment.
  required final pulumi.Input<String> connectedEnvironmentName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateName': certificateName,
      'connectedEnvironmentName': connectedEnvironmentName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateName: pulumi.decodeInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      connectedEnvironmentName: pulumi.decodeInput(
        map['connectedEnvironmentName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
