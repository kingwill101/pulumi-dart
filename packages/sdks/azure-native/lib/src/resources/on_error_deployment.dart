// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'on_error_deployment_type.dart';

/// Deployment on error behavior.
class const OnErrorDeployment({
  /// The deployment to be used on error case.
  final pulumi.Input<String?>? deploymentName,

  /// The deployment on error behavior type. Possible values are LastSuccessful and SpecificDeployment.
  final pulumi.Input<OnErrorDeploymentType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentName': ?deploymentName,
      'type':
          ?pulumi.Input.mapOptionalInputValue<OnErrorDeploymentType, String>(
            type,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentName: pulumi.decodeOptionalInput(
        map['deploymentName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        OnErrorDeploymentType.fromValue,
      ),
    );
  }
}
