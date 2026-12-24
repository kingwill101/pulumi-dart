// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_applicationinsights_get_workbook_args_doc}
/// Arguments for getWorkbook.
/// {@endtemplate}
/// {@macro pulumi_applicationinsights_get_workbook_args_doc}
class const GetWorkbookArgs({
  /// Flag indicating whether or not to return the full content for each applicable workbook. If false, only return summary content for workbooks.
  final pulumi.Input<bool?>? canFetchContent,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workbook resource. The value must be an UUID.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canFetchContent': ?canFetchContent,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canFetchContent: pulumi.decodeOptionalInput(
        map['canFetchContent'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
