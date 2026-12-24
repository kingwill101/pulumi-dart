// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'synchronization_secret_credential.dart';

/// {@template pulumi_index_synchronization_secret_synchronization_secret_args_doc}
/// The set of arguments for SynchronizationSecret.
/// {@endtemplate}
/// {@macro pulumi_index_synchronization_secret_synchronization_secret_args_doc}
class const SynchronizationSecretArgs({
  /// One or more `credential` blocks as documented below.
  final pulumi.Input<List<SynchronizationSecretCredential>?>? credentials,

  /// The ID of the service principal for which this synchronization secrets should be stored. Changing this field forces a new resource to be created.
  required final pulumi.Input<String> servicePrincipalId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            List<SynchronizationSecretCredential>,
            List<Map<String, dynamic>>
          >(
            credentials,
            (value) =>
                pulumi.Input.encodeList<
                  SynchronizationSecretCredential,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'servicePrincipalId': servicePrincipalId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentials: pulumi.decodeOptionalInput(
        map['credentials'],
        (value) => pulumi.decodeObjectList(
          value,
          SynchronizationSecretCredential.fromMap,
        ),
      ),
      servicePrincipalId: pulumi.decodeInput(
        map['servicePrincipalId'],
        pulumi.decodeString,
      ),
    );
  }
}
