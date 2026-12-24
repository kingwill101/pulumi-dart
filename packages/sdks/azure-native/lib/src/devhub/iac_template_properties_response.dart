// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iac_template_details_response.dart';

/// Properties of a IacTemplate.
class const IacTemplatePropertiesResponse({
  /// the sample instance name of the template
  final pulumi.Input<String?>? instanceName,

  /// the source stage of the template
  final pulumi.Input<String?>? instanceStage,

  /// Determines the authorization status of requests.
  final pulumi.Input<String?>? quickStartTemplateType,

  /// the source store of the template
  final pulumi.Input<String?>? sourceResourceId,
  final pulumi.Input<List<IacTemplateDetailsResponse>?>? templateDetails,

  /// Template Name
  final pulumi.Input<String?>? templateName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceName': ?instanceName,
      'instanceStage': ?instanceStage,
      'quickStartTemplateType': ?quickStartTemplateType,
      'sourceResourceId': ?sourceResourceId,
      'templateDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<IacTemplateDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            templateDetails,
            (value) =>
                pulumi.Input.encodeList<
                  IacTemplateDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'templateName': ?templateName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceName: pulumi.decodeOptionalInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      instanceStage: pulumi.decodeOptionalInput(
        map['instanceStage'],
        pulumi.decodeString,
      ),
      quickStartTemplateType: pulumi.decodeOptionalInput(
        map['quickStartTemplateType'],
        pulumi.decodeString,
      ),
      sourceResourceId: pulumi.decodeOptionalInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      templateDetails: pulumi.decodeOptionalInput(
        map['templateDetails'],
        (value) =>
            pulumi.decodeObjectList(value, IacTemplateDetailsResponse.fromMap),
      ),
      templateName: pulumi.decodeOptionalInput(
        map['templateName'],
        pulumi.decodeString,
      ),
    );
  }
}
