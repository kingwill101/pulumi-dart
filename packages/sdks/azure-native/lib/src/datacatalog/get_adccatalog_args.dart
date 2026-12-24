// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datacatalog_get_adccatalog_args_doc}
/// Arguments for getADCCatalog.
/// {@endtemplate}
/// {@macro pulumi_datacatalog_get_adccatalog_args_doc}
class const GetADCCatalogArgs({
  /// The name of the data catalog in the specified subscription and resource group.
  required final pulumi.Input<String> catalogName,

  /// The name of the resource group within the user's subscription. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogName': catalogName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogName: pulumi.decodeInput(map['catalogName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
