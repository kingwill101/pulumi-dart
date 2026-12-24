// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_app_logic_app_args_doc}
/// The set of arguments for LogicApp.
/// {@endtemplate}
/// {@macro pulumi_app_logic_app_args_doc}
class const LogicAppArgs({
  /// Name of the Container App.
  required final pulumi.Input<String> containerAppName,

  /// Name of the Logic App, the extension resource.
  final pulumi.Input<String?>? logicAppName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerAppName': containerAppName,
      'logicAppName': ?logicAppName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerAppName: pulumi.decodeInput(
        map['containerAppName'],
        pulumi.decodeString,
      ),
      logicAppName: pulumi.decodeOptionalInput(
        map['logicAppName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
