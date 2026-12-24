// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppHostingBackendManagedResourceRunService({
  /// (Output)
  /// The name of the Cloud Run
  /// [`service`](https://cloud.google.com/run/docs/reference/rest/v2/projects.locations.services#resource:-service),
  /// in the format:
  /// projects/{project}/locations/{location}/services/{serviceId}
  final pulumi.Input<String?>? service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'service': ?service};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
    );
  }
}
