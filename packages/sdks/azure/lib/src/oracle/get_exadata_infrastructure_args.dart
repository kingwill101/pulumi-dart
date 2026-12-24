// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_oracle_get_exadata_infrastructure_get_exadata_infrastructure_args_doc}
/// Arguments for getExadataInfrastructure.
/// {@endtemplate}
/// {@macro pulumi_oracle_get_exadata_infrastructure_get_exadata_infrastructure_args_doc}
class const GetExadataInfrastructureArgs({
  /// The name of this Cloud Exadata Infrastructure.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Cloud Exadata Infrastructure exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
