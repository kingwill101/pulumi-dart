// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_replication_auto.dart';
import 'secret_replication_user_managed.dart';

class const SecretReplication({
  /// The Secret will automatically be replicated without any restrictions.
  /// Structure is documented below.
  final pulumi.Input<SecretReplicationAuto?>? auto,

  /// The Secret will be replicated to the regions specified by the user.
  /// Structure is documented below.
  final pulumi.Input<SecretReplicationUserManaged?>? userManaged,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auto':
          ?pulumi.Input.mapOptionalInputValue<
            SecretReplicationAuto,
            Map<String, dynamic>
          >(auto, (value) => value.toMap()),
      'userManaged':
          ?pulumi.Input.mapOptionalInputValue<
            SecretReplicationUserManaged,
            Map<String, dynamic>
          >(userManaged, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auto: pulumi.decodeOptionalObjectInput(
        map['auto'],
        SecretReplicationAuto.fromMap,
      ),
      userManaged: pulumi.decodeOptionalObjectInput(
        map['userManaged'],
        SecretReplicationUserManaged.fromMap,
      ),
    );
  }
}
