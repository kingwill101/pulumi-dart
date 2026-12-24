// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ApplicationKnownClients resources.
class const ApplicationKnownClientsState({
  /// The resource ID of the application registration. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? applicationId,

  /// A set of client IDs for the known applications.
  final pulumi.Input<List<String>?>? knownClientIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'knownClientIds': ?knownClientIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      knownClientIds: pulumi.decodeOptionalInput(
        map['knownClientIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
