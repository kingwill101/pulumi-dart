// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iac_template_details.dart';

/// Properties of a IacTemplate.
class const IacTemplateProperties({
  /// the sample instance name of the template
  final pulumi.Input<String?>? instanceName,

  /// the source stage of the template
  final pulumi.Input<String?>? instanceStage,

  /// Determines the authorization status of requests.
  final pulumi.Input<dynamic>? quickStartTemplateType,

  /// the source store of the template
  final pulumi.Input<String?>? sourceResourceId,
  final pulumi.Input<List<IacTemplateDetails>?>? templateDetails,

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
            List<IacTemplateDetails>,
            List<Map<String, dynamic>>
          >(
            templateDetails,
            (value) =>
                pulumi.Input.encodeList<
                  IacTemplateDetails,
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
        (value) => value,
      ),
      sourceResourceId: pulumi.decodeOptionalInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      templateDetails: pulumi.decodeOptionalInput(
        map['templateDetails'],
        (value) => pulumi.decodeObjectList(value, IacTemplateDetails.fromMap),
      ),
      templateName: pulumi.decodeOptionalInput(
        map['templateName'],
        pulumi.decodeString,
      ),
    );
  }
}
