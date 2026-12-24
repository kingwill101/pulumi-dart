// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_api_method.dart';

class const ServiceApi({
  /// A list of Method objects; structure is documented below.
  final pulumi.Input<List<ServiceApiMethod>?>? methods,

  /// The simple name of the endpoint as described in the config.
  final pulumi.Input<String?>? name,

  /// `SYNTAX_PROTO2` or `SYNTAX_PROTO3`.
  final pulumi.Input<String?>? syntax,

  /// A version string for this api. If specified, will have the form major-version.minor-version, e.g. `1.10`.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'methods':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceApiMethod>,
            List<Map<String, dynamic>>
          >(
            methods,
            (value) =>
                pulumi.Input.encodeList<ServiceApiMethod, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'name': ?name,
      'syntax': ?syntax,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      methods: pulumi.decodeOptionalInput(
        map['methods'],
        (value) => pulumi.decodeObjectList(value, ServiceApiMethod.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      syntax: pulumi.decodeOptionalInput(map['syntax'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
