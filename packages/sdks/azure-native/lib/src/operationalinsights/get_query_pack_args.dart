// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_operationalinsights_get_query_pack_args_doc}
/// Arguments for getQueryPack.
/// {@endtemplate}
/// {@macro pulumi_operationalinsights_get_query_pack_args_doc}
class const GetQueryPackArgs({
  /// The name of the Log Analytics QueryPack resource.
  required final pulumi.Input<String> queryPackName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queryPackName': queryPackName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queryPackName: pulumi.decodeInput(
        map['queryPackName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
