// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'wsdl_service.dart';

/// The WSDL definition
class const WsdlDefinition({
  /// The WSDL content
  final pulumi.Input<String?>? content,

  /// The WSDL import method
  final pulumi.Input<dynamic>? importMethod,

  /// The service with name and endpoint names
  final pulumi.Input<WsdlService?>? service,

  /// The WSDL URL
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content,
      'importMethod': ?importMethod,
      'service':
          ?pulumi.Input.mapOptionalInputValue<
            WsdlService,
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
        (value) => value,
      ),
      service: pulumi.decodeOptionalObjectInput(
        map['service'],
        WsdlService.fromMap,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
