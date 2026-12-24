// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datalakestore_trusted_id_provider_args_doc}
/// The set of arguments for TrustedIdProvider.
/// {@endtemplate}
/// {@macro pulumi_datalakestore_trusted_id_provider_args_doc}
class const TrustedIdProviderArgs({
  /// The name of the Data Lake Store account.
  required final pulumi.Input<String> accountName,

  /// The URL of this trusted identity provider.
  required final pulumi.Input<String> idProvider,

  /// The name of the Azure resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the trusted identity provider. This is used for differentiation of providers in the account.
  final pulumi.Input<String?>? trustedIdProviderName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'idProvider': idProvider,
      'resourceGroupName': resourceGroupName,
      'trustedIdProviderName': ?trustedIdProviderName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      idProvider: pulumi.decodeInput(map['idProvider'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      trustedIdProviderName: pulumi.decodeOptionalInput(
        map['trustedIdProviderName'],
        pulumi.decodeString,
      ),
    );
  }
}
