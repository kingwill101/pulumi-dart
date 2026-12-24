// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource creation begin.
class const ResourceTypeExtensionOptionsResourceCreationBegin({
  /// The request.
  final pulumi.Input<List<dynamic>?>? request,

  /// The response.
  final pulumi.Input<List<dynamic>?>? response,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'request': ?request, 'response': ?response};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      request: pulumi.decodeOptionalInput(
        map['request'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      response: pulumi.decodeOptionalInput(
        map['response'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
