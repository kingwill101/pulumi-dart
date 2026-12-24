// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'header.dart';

/// Configuration of otlp
class const OtlpConfiguration({
  /// The endpoint of otlp configuration
  final pulumi.Input<String?>? endpoint,

  /// Headers of otlp configurations
  final pulumi.Input<List<Header>?>? headers,

  /// Boolean indicating if otlp configuration is insecure
  final pulumi.Input<bool?>? insecure,

  /// The name of otlp configuration
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': ?endpoint,
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<Header>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) => pulumi.Input.encodeList<Header, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'insecure': ?insecure,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(value, Header.fromMap),
      ),
      insecure: pulumi.decodeOptionalInput(map['insecure'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
