// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_fulfillment_feature.dart';
import 'environment_fulfillment_generic_web_service.dart';

class const EnvironmentFulfillment({
  /// The human-readable name of the fulfillment, unique within the agent.
  final pulumi.Input<String?>? displayName,

  /// The field defines whether the fulfillment is enabled for certain features.
  /// Structure is documented below.
  final pulumi.Input<List<EnvironmentFulfillmentFeature>?>? features,

  /// Represents configuration for a generic web service.
  /// Structure is documented below.
  final pulumi.Input<EnvironmentFulfillmentGenericWebService?>?
  genericWebService,

  /// The unique identifier of the fulfillment. Supports the following formats:
  /// - projects/&lt;Project ID&gt;/agent/fulfillment
  /// - projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/agent/fulfillment
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'features':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentFulfillmentFeature>,
            List<Map<String, dynamic>>
          >(
            features,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentFulfillmentFeature,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'genericWebService':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentFulfillmentGenericWebService,
            Map<String, dynamic>
          >(genericWebService, (value) => value.toMap()),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      features: pulumi.decodeOptionalInput(
        map['features'],
        (value) => pulumi.decodeObjectList(
          value,
          EnvironmentFulfillmentFeature.fromMap,
        ),
      ),
      genericWebService: pulumi.decodeOptionalObjectInput(
        map['genericWebService'],
        EnvironmentFulfillmentGenericWebService.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
