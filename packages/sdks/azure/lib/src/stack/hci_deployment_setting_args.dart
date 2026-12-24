// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hci_deployment_setting_scale_unit.dart';

/// {@template pulumi_stack_hci_deployment_setting_hci_deployment_setting_args_doc}
/// The set of arguments for HciDeploymentSetting.
/// {@endtemplate}
/// {@macro pulumi_stack_hci_deployment_setting_hci_deployment_setting_args_doc}
class const HciDeploymentSettingArgs({
  /// Specifies a list of IDs of Azure ARC machine resource to be part of cluster. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<List<String>> arcResourceIds,

  /// One or more `scaleUnit` blocks as defined below. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<List<HciDeploymentSettingScaleUnit>> scaleUnits,

  /// The ID of the Azure Stack HCI cluster. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<String> stackHciClusterId,

  /// The deployment template version. The format must be a set of numbers separated by dots such as `10.0.0.0`. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcResourceIds': arcResourceIds,
      'scaleUnits':
          pulumi.Input.mapInputValue<
            List<HciDeploymentSettingScaleUnit>,
            List<Map<String, dynamic>>
          >(
            scaleUnits,
            (value) =>
                pulumi.Input.encodeList<
                  HciDeploymentSettingScaleUnit,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stackHciClusterId': stackHciClusterId,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arcResourceIds: pulumi.decodeInput(
        map['arcResourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scaleUnits: pulumi.decodeInput(
        map['scaleUnits'],
        (value) => pulumi.decodeObjectList(
          value,
          HciDeploymentSettingScaleUnit.fromMap,
        ),
      ),
      stackHciClusterId: pulumi.decodeInput(
        map['stackHciClusterId'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
