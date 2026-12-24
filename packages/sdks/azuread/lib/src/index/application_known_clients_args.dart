// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_application_known_clients_application_known_clients_args_doc}
/// The set of arguments for ApplicationKnownClients.
/// {@endtemplate}
/// {@macro pulumi_index_application_known_clients_application_known_clients_args_doc}
class const ApplicationKnownClientsArgs({
  /// The resource ID of the application registration. Changing this forces a new resource to be created.
  required final pulumi.Input<String> applicationId,

  /// A set of client IDs for the known applications.
  required final pulumi.Input<List<String>> knownClientIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'knownClientIds': knownClientIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      knownClientIds: pulumi.decodeInput(
        map['knownClientIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
