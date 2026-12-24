// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'availability_group_configure.dart';

/// The properties of Arc Sql availability group replica resource
class const SqlAvailabilityGroupReplicaResourceProperties({
  /// null
  final pulumi.Input<AvailabilityGroupConfigure?>? configure,

  /// The replica name.
  final pulumi.Input<String?>? replicaName,

  /// Resource id of this replica. This is required for a distributed availability group, in which case it describes the location of the availability group that hosts one replica in the DAG. In a non-distributed availability group this field is optional but can be used to store the Azure resource id for AG.
  final pulumi.Input<String?>? replicaResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configure':
          ?pulumi.Input.mapOptionalInputValue<
            AvailabilityGroupConfigure,
            Map<String, dynamic>
          >(configure, (value) => value.toMap()),
      'replicaName': ?replicaName,
      'replicaResourceId': ?replicaResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configure: pulumi.decodeOptionalObjectInput(
        map['configure'],
        AvailabilityGroupConfigure.fromMap,
      ),
      replicaName: pulumi.decodeOptionalInput(
        map['replicaName'],
        pulumi.decodeString,
      ),
      replicaResourceId: pulumi.decodeOptionalInput(
        map['replicaResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
