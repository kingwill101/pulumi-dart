// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datalakestore_get_trusted_id_provider_args_doc}
/// Arguments for getTrustedIdProvider.
/// {@endtemplate}
/// {@macro pulumi_datalakestore_get_trusted_id_provider_args_doc}
class const GetTrustedIdProviderArgs({
  /// The name of the Data Lake Store account.
  required final pulumi.Input<String> accountName,

  /// The name of the Azure resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the trusted identity provider to retrieve.
  required final pulumi.Input<String> trustedIdProviderName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'resourceGroupName': resourceGroupName,
      'trustedIdProviderName': trustedIdProviderName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      trustedIdProviderName: pulumi.decodeInput(
        map['trustedIdProviderName'],
        pulumi.decodeString,
      ),
    );
  }
}
