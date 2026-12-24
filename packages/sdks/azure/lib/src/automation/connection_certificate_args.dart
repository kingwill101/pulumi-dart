// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_connection_certificate_connection_certificate_args_doc}
/// The set of arguments for ConnectionCertificate.
/// {@endtemplate}
/// {@macro pulumi_automation_connection_certificate_connection_certificate_args_doc}
class const ConnectionCertificateArgs({
  /// The name of the automation account in which the Connection is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> automationAccountName,

  /// The name of the automation certificate.
  required final pulumi.Input<String> automationCertificateName,

  /// A description for this Connection.
  final pulumi.Input<String?>? description,

  /// Specifies the name of the Connection. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which the Connection is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The id of subscription where the automation certificate exists.
  required final pulumi.Input<String> subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'automationCertificateName': automationCertificateName,
      'description': ?description,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'subscriptionId': subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      automationCertificateName: pulumi.decodeInput(
        map['automationCertificateName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
