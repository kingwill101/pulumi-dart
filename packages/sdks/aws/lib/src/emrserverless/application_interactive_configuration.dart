// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationInteractiveConfiguration({
  /// Enables an Apache Livy endpoint that you can connect to and run interactive jobs.
  final pulumi.Input<bool?>? livyEndpointEnabled,

  /// Enables you to connect an application to Amazon EMR Studio to run interactive workloads in a notebook.
  final pulumi.Input<bool?>? studioEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'livyEndpointEnabled': ?livyEndpointEnabled,
      'studioEnabled': ?studioEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      livyEndpointEnabled: pulumi.decodeOptionalInput(
        map['livyEndpointEnabled'],
        pulumi.decodeBool,
      ),
      studioEnabled: pulumi.decodeOptionalInput(
        map['studioEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
