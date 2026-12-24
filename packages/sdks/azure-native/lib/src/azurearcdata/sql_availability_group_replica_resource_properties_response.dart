// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'availability_group_configure_response.dart';
import 'availability_group_state_response.dart';

/// The properties of Arc Sql availability group replica resource
class const SqlAvailabilityGroupReplicaResourcePropertiesResponse({
  /// null
  final pulumi.Input<AvailabilityGroupConfigureResponse?>? configure,

  /// ID GUID of the availability group.
  required final pulumi.Input<String> replicaId,

  /// The replica name.
  final pulumi.Input<String?>? replicaName,

  /// Resource id of this replica. This is required for a distributed availability group, in which case it describes the location of the availability group that hosts one replica in the DAG. In a non-distributed availability group this field is optional but can be used to store the Azure resource id for AG.
  final pulumi.Input<String?>? replicaResourceId,

  /// null
  final pulumi.Input<AvailabilityGroupStateResponse?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configure':
          ?pulumi.Input.mapOptionalInputValue<
            AvailabilityGroupConfigureResponse,
            Map<String, dynamic>
          >(configure, (value) => value.toMap()),
      'replicaId': replicaId,
      'replicaName': ?replicaName,
      'replicaResourceId': ?replicaResourceId,
      'state':
          ?pulumi.Input.mapOptionalInputValue<
            AvailabilityGroupStateResponse,
            Map<String, dynamic>
          >(state, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configure: pulumi.decodeOptionalObjectInput(
        map['configure'],
        AvailabilityGroupConfigureResponse.fromMap,
      ),
      replicaId: pulumi.decodeInput(map['replicaId'], pulumi.decodeString),
      replicaName: pulumi.decodeOptionalInput(
        map['replicaName'],
        pulumi.decodeString,
      ),
      replicaResourceId: pulumi.decodeOptionalInput(
        map['replicaResourceId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalObjectInput(
        map['state'],
        AvailabilityGroupStateResponse.fromMap,
      ),
    );
  }
}
