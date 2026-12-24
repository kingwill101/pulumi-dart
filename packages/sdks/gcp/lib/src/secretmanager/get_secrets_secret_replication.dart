// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_secrets_secret_replication_auto.dart';
import 'get_secrets_secret_replication_user_managed.dart';

class const GetSecretsSecretReplication({
  /// The Secret will automatically be replicated without any restrictions.
  /// Structure is documented below.
  required final pulumi.Input<List<GetSecretsSecretReplicationAuto>> autos,

  /// The Secret will be replicated to the regions specified by the user.
  /// Structure is documented below.
  required final pulumi.Input<List<GetSecretsSecretReplicationUserManaged>>
  userManageds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autos':
          pulumi.Input.mapInputValue<
            List<GetSecretsSecretReplicationAuto>,
            List<Map<String, dynamic>>
          >(
            autos,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecretsSecretReplicationAuto,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'userManageds':
          pulumi.Input.mapInputValue<
            List<GetSecretsSecretReplicationUserManaged>,
            List<Map<String, dynamic>>
          >(
            userManageds,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecretsSecretReplicationUserManaged,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autos: pulumi.decodeInput(
        map['autos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecretsSecretReplicationAuto.fromMap,
        ),
      ),
      userManageds: pulumi.decodeInput(
        map['userManageds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecretsSecretReplicationUserManaged.fromMap,
        ),
      ),
    );
  }
}
