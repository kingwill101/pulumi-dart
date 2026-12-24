// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'settings.dart';

/// {@template pulumi_migrate_business_case_operation_args_doc}
/// The set of arguments for BusinessCaseOperation.
/// {@endtemplate}
/// {@macro pulumi_migrate_business_case_operation_args_doc}
class const BusinessCaseOperationArgs({
  /// Business case ARM name
  final pulumi.Input<String?>? businessCaseName,

  /// Assessment Project Name
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Business case settings.
  final pulumi.Input<Settings?>? settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'businessCaseName': ?businessCaseName,
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<Settings, Map<String, dynamic>>(
            settings,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      businessCaseName: pulumi.decodeOptionalInput(
        map['businessCaseName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        Settings.fromMap,
      ),
    );
  }
}
