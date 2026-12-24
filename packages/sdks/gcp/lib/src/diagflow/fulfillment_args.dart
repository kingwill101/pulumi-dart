// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fulfillment_feature.dart';
import 'fulfillment_generic_web_service.dart';

/// {@template pulumi_diagflow_fulfillment_fulfillment_args_doc}
/// The set of arguments for Fulfillment.
/// {@endtemplate}
/// {@macro pulumi_diagflow_fulfillment_fulfillment_args_doc}
class const FulfillmentArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The human-readable name of the fulfillment, unique within the agent.
  required final pulumi.Input<String> displayName,

  /// Whether fulfillment is enabled.
  final pulumi.Input<bool?>? enabled,

  /// The field defines whether the fulfillment is enabled for certain features.
  /// Structure is documented below.
  final pulumi.Input<List<FulfillmentFeature>?>? features,

  /// Represents configuration for a generic web service. Dialogflow supports two mechanisms for authentications: - Basic authentication with username and password. - Authentication with additional authentication headers.
  /// Structure is documented below.
  final pulumi.Input<FulfillmentGenericWebService?>? genericWebService,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'displayName': displayName,
      'enabled': ?enabled,
      'features':
          ?pulumi.Input.mapOptionalInputValue<
            List<FulfillmentFeature>,
            List<Map<String, dynamic>>
          >(
            features,
            (value) =>
                pulumi.Input.encodeList<
                  FulfillmentFeature,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'genericWebService':
          ?pulumi.Input.mapOptionalInputValue<
            FulfillmentGenericWebService,
            Map<String, dynamic>
          >(genericWebService, (value) => value.toMap()),
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      features: pulumi.decodeOptionalInput(
        map['features'],
        (value) => pulumi.decodeObjectList(value, FulfillmentFeature.fromMap),
      ),
      genericWebService: pulumi.decodeOptionalObjectInput(
        map['genericWebService'],
        FulfillmentGenericWebService.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
