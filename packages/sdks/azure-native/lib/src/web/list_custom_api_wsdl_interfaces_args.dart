// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'wsdl_service.dart';

/// {@template pulumi_web_list_custom_api_wsdl_interfaces_args_doc}
/// Arguments for listCustomApiWsdlInterfaces.
/// {@endtemplate}
/// {@macro pulumi_web_list_custom_api_wsdl_interfaces_args_doc}
class const ListCustomApiWsdlInterfacesArgs({
  /// The WSDL content
  final pulumi.Input<String?>? content,

  /// The WSDL import method
  final pulumi.Input<dynamic>? importMethod,

  /// The location
  required final pulumi.Input<String> location,

  /// The service with name and endpoint names
  final pulumi.Input<WsdlService?>? service,

  /// Subscription Id
  final pulumi.Input<String?>? subscriptionId,

  /// The WSDL URL
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content,
      'importMethod': ?importMethod,
      'location': location,
      'service':
          ?pulumi.Input.mapOptionalInputValue<
            WsdlService,
            Map<String, dynamic>
          >(service, (value) => value.toMap()),
      'subscriptionId': ?subscriptionId,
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
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      service: pulumi.decodeOptionalObjectInput(
        map['service'],
        WsdlService.fromMap,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
