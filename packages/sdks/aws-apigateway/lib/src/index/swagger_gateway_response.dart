// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SwaggerGatewayResponse({
  final pulumi.Input<Map<String, String>?>? responseParameters,
  final pulumi.Input<Map<String, String>?>? responseTemplates,
  final pulumi.Input<double?>? statusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'responseParameters': ?responseParameters,
      'responseTemplates': ?responseTemplates,
      'statusCode': ?statusCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      responseParameters: pulumi.decodeOptionalInput(
        map['responseParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      responseTemplates: pulumi.decodeOptionalInput(
        map['responseTemplates'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      statusCode: pulumi.decodeOptionalInput(
        map['statusCode'],
        pulumi.decodeNumber,
      ),
    );
  }
}
