// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_secrets_secret_replication_user_managed_replica.dart';

class const GetSecretsSecretReplicationUserManaged({
  /// The list of Replicas for this Secret.
  /// Structure is documented below.
  required final pulumi.Input<
    List<GetSecretsSecretReplicationUserManagedReplica>
  >
  replicas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'replicas':
          pulumi.Input.mapInputValue<
            List<GetSecretsSecretReplicationUserManagedReplica>,
            List<Map<String, dynamic>>
          >(
            replicas,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecretsSecretReplicationUserManagedReplica,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replicas: pulumi.decodeInput(
        map['replicas'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecretsSecretReplicationUserManagedReplica.fromMap,
        ),
      ),
    );
  }
}
