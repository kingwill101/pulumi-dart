// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'header_response.dart';

/// Configuration of otlp
class const OtlpConfigurationResponse({
  /// The endpoint of otlp configuration
  final pulumi.Input<String?>? endpoint,

  /// Headers of otlp configurations
  final pulumi.Input<List<HeaderResponse>?>? headers,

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
            List<HeaderResponse>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<HeaderResponse, Map<String, dynamic>>(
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
        (value) => pulumi.decodeObjectList(value, HeaderResponse.fromMap),
      ),
      insecure: pulumi.decodeOptionalInput(map['insecure'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
