// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceDeploymentScriptPowerShellIdentity({
  /// Specifies the list of user-assigned managed identity IDs associated with the resource. Changing this forces a new resource to be created.
  required final pulumi.Input<List<String>> identityIds,

  /// Type of the managed identity. The only possible value is `UserAssigned`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'identityIds': identityIds, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityIds: pulumi.decodeInput(
        map['identityIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
