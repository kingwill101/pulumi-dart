// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hci_deployment_setting_scale_unit.dart';

/// Input properties used for looking up and filtering HciDeploymentSetting resources.
class const HciDeploymentSettingState({
  /// Specifies a list of IDs of Azure ARC machine resource to be part of cluster. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<List<String>?>? arcResourceIds,

  /// One or more `scaleUnit` blocks as defined below. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<List<HciDeploymentSettingScaleUnit>?>? scaleUnits,

  /// The ID of the Azure Stack HCI cluster. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<String?>? stackHciClusterId,

  /// The deployment template version. The format must be a set of numbers separated by dots such as `10.0.0.0`. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcResourceIds': ?arcResourceIds,
      'scaleUnits':
          ?pulumi.Input.mapOptionalInputValue<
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
      'stackHciClusterId': ?stackHciClusterId,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arcResourceIds: pulumi.decodeOptionalInput(
        map['arcResourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scaleUnits: pulumi.decodeOptionalInput(
        map['scaleUnits'],
        (value) => pulumi.decodeObjectList(
          value,
          HciDeploymentSettingScaleUnit.fromMap,
        ),
      ),
      stackHciClusterId: pulumi.decodeOptionalInput(
        map['stackHciClusterId'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
