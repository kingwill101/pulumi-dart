// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_webhook_generic_web_service_response.dart';

/// Represents configuration for a [Service Directory](https://cloud.google.com/service-directory) service.
class const GoogleCloudDialogflowCxV3beta1WebhookServiceDirectoryConfigResponse({
  /// Generic Service configuration of this webhook.
  required final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1WebhookGenericWebServiceResponse
  >
  genericWebService,

  /// The name of [Service Directory](https://cloud.google.com/service-directory) service. Format: `projects//locations//namespaces//services/`. `Location ID` of the service directory must be the same as the location of the agent.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'genericWebService':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1WebhookGenericWebServiceResponse,
            Map<String, dynamic>
          >(genericWebService, (value) => value.toMap()),
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      genericWebService: pulumi.decodeObjectInput(
        map['genericWebService'],
        GoogleCloudDialogflowCxV3beta1WebhookGenericWebServiceResponse.fromMap,
      ),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
