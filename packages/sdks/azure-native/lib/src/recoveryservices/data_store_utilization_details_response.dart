// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the appliance resource.
class const DataStoreUtilizationDetailsResponse({
  /// The datastore name.
  required final pulumi.Input<String> dataStoreName,

  /// The total snapshots created for server migration in the datastore.
  required final pulumi.Input<double> totalSnapshotsCreated,

  /// The total count of snapshots supported by the datastore.
  required final pulumi.Input<double> totalSnapshotsSupported,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStoreName': dataStoreName,
      'totalSnapshotsCreated': totalSnapshotsCreated,
      'totalSnapshotsSupported': totalSnapshotsSupported,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStoreName: pulumi.decodeInput(
        map['dataStoreName'],
        pulumi.decodeString,
      ),
      totalSnapshotsCreated: pulumi.decodeInput(
        map['totalSnapshotsCreated'],
        pulumi.decodeNumber,
      ),
      totalSnapshotsSupported: pulumi.decodeInput(
        map['totalSnapshotsSupported'],
        pulumi.decodeNumber,
      ),
    );
  }
}
