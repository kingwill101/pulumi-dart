// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_keyvault_managed_storage_account_sas_token_definition_managed_storage_account_sas_token_definition_args_doc}
/// The set of arguments for ManagedStorageAccountSasTokenDefinition.
/// {@endtemplate}
/// {@macro pulumi_keyvault_managed_storage_account_sas_token_definition_managed_storage_account_sas_token_definition_args_doc}
class const ManagedStorageAccountSasTokenDefinitionArgs({
  /// The ID of the Managed Storage Account.
  required final pulumi.Input<String> managedStorageAccountId,

  /// The name which should be used for this SAS Definition.
  final pulumi.Input<String?>? name,

  /// The SAS definition token template signed with an arbitrary key. Tokens created according to the SAS definition will have the same properties as the template, but regenerated with a new validity period.
  required final pulumi.Input<String> sasTemplateUri,

  /// The type of SAS token the SAS definition will create. Possible values are `account` and `service`.
  required final pulumi.Input<String> sasType,

  /// A mapping of tags which should be assigned to the SAS Definition. Changing this forces a new resource to be created.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Validity period of SAS token. Value needs to be in [ISO 8601 duration format](https://en.wikipedia.org/wiki/ISO_8601#Durations).
  required final pulumi.Input<String> validityPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedStorageAccountId': managedStorageAccountId,
      'name': ?name,
      'sasTemplateUri': sasTemplateUri,
      'sasType': sasType,
      'tags': ?tags,
      'validityPeriod': validityPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedStorageAccountId: pulumi.decodeInput(
        map['managedStorageAccountId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sasTemplateUri: pulumi.decodeInput(
        map['sasTemplateUri'],
        pulumi.decodeString,
      ),
      sasType: pulumi.decodeInput(map['sasType'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      validityPeriod: pulumi.decodeInput(
        map['validityPeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
