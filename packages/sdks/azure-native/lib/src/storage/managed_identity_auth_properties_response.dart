// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The managed identity auth properties for dataShare connection.
class const ManagedIdentityAuthPropertiesResponse({
  /// ARM ResourceId of the managed identity that should be used to authenticate to the backing data source.
  final pulumi.Input<String?>? identityResourceId,

  /// The auth type supported for bucket connection in storage connector.
  /// Expected value is 'ManagedIdentity'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityResourceId': ?identityResourceId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityResourceId: pulumi.decodeOptionalInput(
        map['identityResourceId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
