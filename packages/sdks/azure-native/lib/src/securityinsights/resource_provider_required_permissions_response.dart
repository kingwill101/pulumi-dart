// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Required permissions for the connector resource provider that define in ResourceProviders.
/// For more information about the permissions see &lt;see href="https://docs.microsoft.com/en-us/azure/role-based-access-control/role-definitions#actions-format"&gt;here&lt;/see&gt;.
class const ResourceProviderRequiredPermissionsResponse({
  /// Gets or sets a value indicating whether the permission is custom actions (POST).
  final pulumi.Input<bool?>? action,

  /// Gets or sets a value indicating whether the permission is delete action (DELETE).
  final pulumi.Input<bool?>? delete,

  /// Gets or sets a value indicating whether the permission is read action (GET).
  final pulumi.Input<bool?>? read,

  /// Gets or sets a value indicating whether the permission is write action (PUT or PATCH).
  final pulumi.Input<bool?>? write,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'delete': ?delete,
      'read': ?read,
      'write': ?write,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeBool),
      delete: pulumi.decodeOptionalInput(map['delete'], pulumi.decodeBool),
      read: pulumi.decodeOptionalInput(map['read'], pulumi.decodeBool),
      write: pulumi.decodeOptionalInput(map['write'], pulumi.decodeBool),
    );
  }
}
