// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_ca_certificate_args_doc}
/// The set of arguments for CaCertificate.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_ca_certificate_args_doc}
class const CaCertificateArgs({
  /// The CA certificate name.
  final pulumi.Input<String?>? caCertificateName,

  /// Description for the CA Certificate resource.
  final pulumi.Input<String?>? description,

  /// Base64 encoded PEM (Privacy Enhanced Mail) format certificate data.
  final pulumi.Input<String?>? encodedCertificate,

  /// Name of the namespace.
  required final pulumi.Input<String> namespaceName,

  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCertificateName': ?caCertificateName,
      'description': ?description,
      'encodedCertificate': ?encodedCertificate,
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCertificateName: pulumi.decodeOptionalInput(
        map['caCertificateName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encodedCertificate: pulumi.decodeOptionalInput(
        map['encodedCertificate'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
