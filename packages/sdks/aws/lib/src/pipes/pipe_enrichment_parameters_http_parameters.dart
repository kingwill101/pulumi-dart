// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipeEnrichmentParametersHttpParameters({
  final pulumi.Input<Map<String, String>?>? headerParameters,
  final pulumi.Input<String?>? pathParameterValues,
  final pulumi.Input<Map<String, String>?>? queryStringParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerParameters': ?headerParameters,
      'pathParameterValues': ?pathParameterValues,
      'queryStringParameters': ?queryStringParameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headerParameters: pulumi.decodeOptionalInput(
        map['headerParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      pathParameterValues: pulumi.decodeOptionalInput(
        map['pathParameterValues'],
        pulumi.decodeString,
      ),
      queryStringParameters: pulumi.decodeOptionalInput(
        map['queryStringParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
