// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDiscoveredWorkloadWorkloadProperty({
  /// The service project identifier that the underlying cloud resource resides in.
  required final pulumi.Input<String> gcpProject,

  /// The location of the discovered workload.
  required final pulumi.Input<String> location,

  /// The location that the underlying resource resides in if it is zonal.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcpProject': gcpProject,
      'location': location,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcpProject: pulumi.decodeInput(map['gcpProject'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
