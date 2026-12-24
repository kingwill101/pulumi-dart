// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccountApiTokenPermissionGroupsPermissionGroup({
  /// Product category that this permission group belongs to.
  /// Available values: "developer*platform", "ai*and*machine*learning", "dns*and*zones", "app*security", "rules*and*configuration", "cloudflare*one*and*zero*trust", "analytics*and*logs", "network*services", "media", "email*and*messaging", "cache*and*performance", "account*and*billing", "other".
  required final pulumi.Input<String> category,

  /// Public ID.
  required final pulumi.Input<String> id,

  /// Whether the caller can select this permission group when creating a token.
  required final pulumi.Input<bool> isSelectable,

  /// Permission Group Name
  required final pulumi.Input<String> name,

  /// Resources to which the Permission Group is scoped
  required final pulumi.Input<List<String>> scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
      'id': id,
      'isSelectable': isSelectable,
      'name': name,
      'scopes': scopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      isSelectable: pulumi.decodeInput(map['isSelectable'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
