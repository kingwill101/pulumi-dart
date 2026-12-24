// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A condition that applies the override if a line item SKU is found in the SKU group.
class const GoogleCloudChannelV1SkuGroupCondition({
  /// Specifies a SKU group (https://cloud.google.com/skus/sku-groups). Resource name of SKU group. Format: accounts/{account}/skuGroups/{sku_group}. Example: "accounts/C01234/skuGroups/3d50fd57-3157-4577-a5a9-a219b8490041".
  final pulumi.Input<String?>? skuGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'skuGroup': ?skuGroup};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      skuGroup: pulumi.decodeOptionalInput(
        map['skuGroup'],
        pulumi.decodeString,
      ),
    );
  }
}
