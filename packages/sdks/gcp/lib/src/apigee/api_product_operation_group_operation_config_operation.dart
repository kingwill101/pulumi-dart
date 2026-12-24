// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApiProductOperationGroupOperationConfigOperation({
  /// Methods refers to the REST verbs, when none specified, all verb types are allowed.
  final pulumi.Input<List<String>?>? methods,

  /// Required. REST resource path associated with the API proxy or remote service.
  final pulumi.Input<String?>? resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'methods': ?methods, 'resource': ?resource};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      methods: pulumi.decodeOptionalInput(
        map['methods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resource: pulumi.decodeOptionalInput(
        map['resource'],
        pulumi.decodeString,
      ),
    );
  }
}
