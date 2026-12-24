// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_fulfillment_feature_response.dart';
import 'google_cloud_dialogflow_v2beta1_fulfillment_generic_web_service_response.dart';

/// By default, your agent responds to a matched intent with a static response. As an alternative, you can provide a more dynamic response by using fulfillment. When you enable fulfillment for an intent, Dialogflow responds to that intent by calling a service that you define. For example, if an end-user wants to schedule a haircut on Friday, your service can check your database and respond to the end-user with availability information for Friday. For more information, see the [fulfillment guide](https://cloud.google.com/dialogflow/docs/fulfillment-overview).
class const GoogleCloudDialogflowV2beta1FulfillmentResponse({
  /// The human-readable name of the fulfillment, unique within the agent. This field is not used for Fulfillment in an Environment.
  required final pulumi.Input<String> displayName,

  /// Whether fulfillment is enabled.
  required final pulumi.Input<bool> enabled,

  /// The field defines whether the fulfillment is enabled for certain features.
  required final pulumi.Input<
    List<GoogleCloudDialogflowV2beta1FulfillmentFeatureResponse>
  >
  features,

  /// Configuration for a generic web service.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1FulfillmentGenericWebServiceResponse
  >
  genericWebService,

  /// The unique identifier of the fulfillment. Supported formats: - `projects//agent/fulfillment` - `projects//locations//agent/fulfillment` This field is not used for Fulfillment in an Environment.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'enabled': enabled,
      'features':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowV2beta1FulfillmentFeatureResponse>,
            List<Map<String, dynamic>>
          >(
            features,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2beta1FulfillmentFeatureResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'genericWebService':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1FulfillmentGenericWebServiceResponse,
            Map<String, dynamic>
          >(genericWebService, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      features: pulumi.decodeInput(
        map['features'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2beta1FulfillmentFeatureResponse.fromMap,
        ),
      ),
      genericWebService: pulumi.decodeObjectInput(
        map['genericWebService'],
        GoogleCloudDialogflowV2beta1FulfillmentGenericWebServiceResponse
            .fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
