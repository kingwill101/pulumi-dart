// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RestoreWorkloadTargetResourceGcpResource({
  /// Output only. Name of the Google Cloud resource.
  final pulumi.Input<String?>? gcpResourcename,

  /// Required. The location for the backup vault.
  final pulumi.Input<String?>? location,

  /// Output only. Type of the resource.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcpResourcename': ?gcpResourcename,
      'location': ?location,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcpResourcename: pulumi.decodeOptionalInput(
        map['gcpResourcename'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
