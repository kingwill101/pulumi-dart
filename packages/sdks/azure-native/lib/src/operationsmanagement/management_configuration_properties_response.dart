// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'arm_template_parameter_response.dart';

/// ManagementConfiguration properties supported by the OperationsManagement resource provider.
class const ManagementConfigurationPropertiesResponse({
  /// The applicationId of the appliance for this Management.
  final pulumi.Input<String?>? applicationId,

  /// Parameters to run the ARM template
  required final pulumi.Input<List<ArmTemplateParameterResponse>> parameters,

  /// The type of the parent resource.
  required final pulumi.Input<String> parentResourceType,

  /// The provisioning state for the ManagementConfiguration.
  required final pulumi.Input<String> provisioningState,

  /// The Json object containing the ARM template to deploy
  required final pulumi.Input<dynamic> template,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'parameters':
          pulumi.Input.mapInputValue<
            List<ArmTemplateParameterResponse>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ArmTemplateParameterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parentResourceType': parentResourceType,
      'provisioningState': provisioningState,
      'template': template,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ArmTemplateParameterResponse.fromMap,
        ),
      ),
      parentResourceType: pulumi.decodeInput(
        map['parentResourceType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      template: pulumi.decodeInput(map['template'], (value) => value),
    );
  }
}
