// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ManagedStorageAccountSasTokenDefinition resources.
class const ManagedStorageAccountSasTokenDefinitionState({
  /// The ID of the Managed Storage Account.
  final pulumi.Input<String?>? managedStorageAccountId,

  /// The name which should be used for this SAS Definition.
  final pulumi.Input<String?>? name,

  /// The SAS definition token template signed with an arbitrary key. Tokens created according to the SAS definition will have the same properties as the template, but regenerated with a new validity period.
  final pulumi.Input<String?>? sasTemplateUri,

  /// The type of SAS token the SAS definition will create. Possible values are `account` and `service`.
  final pulumi.Input<String?>? sasType,

  /// The ID of the Secret that is created by Managed Storage Account SAS Definition.
  final pulumi.Input<String?>? secretId,

  /// A mapping of tags which should be assigned to the SAS Definition. Changing this forces a new resource to be created.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Validity period of SAS token. Value needs to be in [ISO 8601 duration format](https://en.wikipedia.org/wiki/ISO_8601#Durations).
  final pulumi.Input<String?>? validityPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedStorageAccountId': ?managedStorageAccountId,
      'name': ?name,
      'sasTemplateUri': ?sasTemplateUri,
      'sasType': ?sasType,
      'secretId': ?secretId,
      'tags': ?tags,
      'validityPeriod': ?validityPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedStorageAccountId: pulumi.decodeOptionalInput(
        map['managedStorageAccountId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sasTemplateUri: pulumi.decodeOptionalInput(
        map['sasTemplateUri'],
        pulumi.decodeString,
      ),
      sasType: pulumi.decodeOptionalInput(map['sasType'], pulumi.decodeString),
      secretId: pulumi.decodeOptionalInput(
        map['secretId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      validityPeriod: pulumi.decodeOptionalInput(
        map['validityPeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
