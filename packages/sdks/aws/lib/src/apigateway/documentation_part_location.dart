// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DocumentationPartLocation({
  /// HTTP verb of a method. The default value is `*` for any method.
  final pulumi.Input<String?>? method,

  /// Name of the targeted API entity.
  final pulumi.Input<String?>? name,

  /// URL path of the target. The default value is `/` for the root resource.
  final pulumi.Input<String?>? path,

  /// HTTP status code of a response. The default value is `*` for any status code.
  final pulumi.Input<String?>? statusCode,

  /// Type of API entity to which the documentation content appliesE.g., `API`, `METHOD` or `REQUEST_BODY`
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'method': ?method,
      'name': ?name,
      'path': ?path,
      'statusCode': ?statusCode,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      statusCode: pulumi.decodeOptionalInput(
        map['statusCode'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
