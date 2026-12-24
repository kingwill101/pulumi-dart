// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blob_inventory_policy_rule_filter.dart';

class const BlobInventoryPolicyRule({
  /// A `filter` block as defined above.
  final pulumi.Input<BlobInventoryPolicyRuleFilter?>? filter,

  /// The format of the inventory files. Possible values are `Csv` and `Parquet`.
  required final pulumi.Input<String> format,

  /// The name which should be used for this Blob Inventory Policy Rule.
  required final pulumi.Input<String> name,

  /// The inventory schedule applied by this rule. Possible values are `Daily` and `Weekly`.
  required final pulumi.Input<String> schedule,

  /// A list of fields to be included in the inventory. See the [Azure API reference](https://docs.microsoft.com/rest/api/storagerp/blob-inventory-policies/create-or-update#blobinventorypolicydefinition) for all the supported fields.
  required final pulumi.Input<List<String>> schemaFields,

  /// The scope of the inventory for this rule. Possible values are `Blob` and `Container`.
  required final pulumi.Input<String> scope,

  /// The storage container name to store the blob inventory files for this rule.
  required final pulumi.Input<String> storageContainerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            BlobInventoryPolicyRuleFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'format': format,
      'name': name,
      'schedule': schedule,
      'schemaFields': schemaFields,
      'scope': scope,
      'storageContainerName': storageContainerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        BlobInventoryPolicyRuleFilter.fromMap,
      ),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      schedule: pulumi.decodeInput(map['schedule'], pulumi.decodeString),
      schemaFields: pulumi.decodeInput(
        map['schemaFields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      storageContainerName: pulumi.decodeInput(
        map['storageContainerName'],
        pulumi.decodeString,
      ),
    );
  }
}
