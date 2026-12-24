// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'wsdl_service_response.dart';

/// The WSDL definition
class const WsdlDefinitionResponse({
  /// The WSDL content
  final pulumi.Input<String?>? content,

  /// The WSDL import method
  final pulumi.Input<String?>? importMethod,

  /// The service with name and endpoint names
  final pulumi.Input<WsdlServiceResponse?>? service,

  /// The WSDL URL
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content,
      'importMethod': ?importMethod,
      'service':
          ?pulumi.Input.mapOptionalInputValue<
            WsdlServiceResponse,
            Map<String, dynamic>
          >(service, (value) => value.toMap()),
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      importMethod: pulumi.decodeOptionalInput(
        map['importMethod'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeOptionalObjectInput(
        map['service'],
        WsdlServiceResponse.fromMap,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
