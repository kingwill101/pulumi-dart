// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicefabric_managed_cluster_application_type_version_args_doc}
/// The set of arguments for ManagedClusterApplicationTypeVersion.
/// {@endtemplate}
/// {@macro pulumi_servicefabric_managed_cluster_application_type_version_args_doc}
class const ManagedClusterApplicationTypeVersionArgs({
  /// The URL to the application package
  required final pulumi.Input<String> appPackageUrl,

  /// The name of the application type name resource.
  required final pulumi.Input<String> applicationTypeName,

  /// The name of the cluster resource.
  required final pulumi.Input<String> clusterName,

  /// Resource location depends on the parent resource.
  final pulumi.Input<String?>? location,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Azure resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The application type version.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appPackageUrl': appPackageUrl,
      'applicationTypeName': applicationTypeName,
      'clusterName': clusterName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appPackageUrl: pulumi.decodeInput(
        map['appPackageUrl'],
        pulumi.decodeString,
      ),
      applicationTypeName: pulumi.decodeInput(
        map['applicationTypeName'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
