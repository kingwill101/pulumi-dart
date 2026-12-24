// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyBasedRouteWarning({
  /// (Output)
  /// A warning code, if applicable.
  final pulumi.Input<String?>? code,

  /// (Output)
  /// Metadata about this warning in key: value format. The key should provides more detail on the warning being returned. For example, for warnings where there are no results in a list request for a particular zone, this key might be scope and the key value might be the zone name. Other examples might be a key indicating a deprecated resource and a suggested replacement.
  final pulumi.Input<Map<String, String>?>? data,

  /// (Output)
  /// A human-readable description of the warning code.
  final pulumi.Input<String?>? warningMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': ?code,
      'data': ?data,
      'warningMessage': ?warningMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      data: pulumi.decodeOptionalInput(
        map['data'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      warningMessage: pulumi.decodeOptionalInput(
        map['warningMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
