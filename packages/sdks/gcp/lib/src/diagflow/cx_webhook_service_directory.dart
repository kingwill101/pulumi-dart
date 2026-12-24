// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_webhook_service_directory_generic_web_service.dart';

class const CxWebhookServiceDirectory({
  /// Represents configuration for a generic web service.
  /// Structure is documented below.
  final pulumi.Input<CxWebhookServiceDirectoryGenericWebService?>?
  genericWebService,

  /// The name of Service Directory service.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'genericWebService':
          ?pulumi.Input.mapOptionalInputValue<
            CxWebhookServiceDirectoryGenericWebService,
            Map<String, dynamic>
          >(genericWebService, (value) => value.toMap()),
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      genericWebService: pulumi.decodeOptionalObjectInput(
        map['genericWebService'],
        CxWebhookServiceDirectoryGenericWebService.fromMap,
      ),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
