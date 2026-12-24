// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_get_standard_args_doc}
/// Arguments for getStandard.
/// {@endtemplate}
/// {@macro pulumi_security_get_standard_args_doc}
class const GetStandardArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The Security Standard key - unique key for the standard type
  required final pulumi.Input<String> standardId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'standardId': standardId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      standardId: pulumi.decodeInput(map['standardId'], pulumi.decodeString),
    );
  }
}
