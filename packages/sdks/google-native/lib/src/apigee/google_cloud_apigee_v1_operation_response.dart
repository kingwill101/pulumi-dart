// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the pairing of REST resource path and the actions (verbs) allowed on the resource path.
class const GoogleCloudApigeeV1OperationResponse({
  /// methods refers to the REST verbs as in https://www.w3.org/Protocols/rfc2616/rfc2616-sec9.html. When none specified, all verb types are allowed.
  required final pulumi.Input<List<String>> methods,

  /// REST resource path associated with the API proxy or remote service.
  required final pulumi.Input<String> resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'methods': methods, 'resource': resource};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      methods: pulumi.decodeInput(
        map['methods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resource: pulumi.decodeInput(map['resource'], pulumi.decodeString),
    );
  }
}
