// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatastoreNfsDatastoreGoogleFileService({
  /// Google filestore instance resource name
  /// e.g. projects/my-project/locations/me-west1-b/instances/my-instance
  final pulumi.Input<String?>? filestoreInstance,

  /// Google netapp volume resource name
  /// e.g. projects/my-project/locations/me-west1-b/volumes/my-volume
  final pulumi.Input<String?>? netappVolume,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filestoreInstance': ?filestoreInstance,
      'netappVolume': ?netappVolume,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filestoreInstance: pulumi.decodeOptionalInput(
        map['filestoreInstance'],
        pulumi.decodeString,
      ),
      netappVolume: pulumi.decodeOptionalInput(
        map['netappVolume'],
        pulumi.decodeString,
      ),
    );
  }
}
