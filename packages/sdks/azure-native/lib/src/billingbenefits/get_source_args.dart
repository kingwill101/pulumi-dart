// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_billingbenefits_get_source_args_doc}
/// Arguments for getSource.
/// {@endtemplate}
/// {@macro pulumi_billingbenefits_get_source_args_doc}
class const GetSourceArgs({
  /// Name of the credit
  required final pulumi.Input<String> creditName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the credit source
  required final pulumi.Input<String> sourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creditName': creditName,
      'resourceGroupName': resourceGroupName,
      'sourceName': sourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creditName: pulumi.decodeInput(map['creditName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceName: pulumi.decodeInput(map['sourceName'], pulumi.decodeString),
    );
  }
}
