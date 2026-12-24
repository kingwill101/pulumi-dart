// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datafactory_get_change_data_capture_args_doc}
/// Arguments for getChangeDataCapture.
/// {@endtemplate}
/// {@macro pulumi_datafactory_get_change_data_capture_args_doc}
class const GetChangeDataCaptureArgs({
  /// The change data capture name.
  required final pulumi.Input<String> changeDataCaptureName,

  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changeDataCaptureName': changeDataCaptureName,
      'factoryName': factoryName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changeDataCaptureName: pulumi.decodeInput(
        map['changeDataCaptureName'],
        pulumi.decodeString,
      ),
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
