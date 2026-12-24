// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionUrlMapTest({
  /// Description of this test case.
  final pulumi.Input<String?>? description,

  /// Host portion of the URL.
  required final pulumi.Input<String> host,

  /// Path portion of the URL.
  required final pulumi.Input<String> path,

  /// A reference to expected RegionBackendService resource the given URL should be mapped to.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'host': host,
      'path': path,
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
