// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CloudExadataInfrastructureExascaleConfig resources.
class const CloudExadataInfrastructureExascaleConfigState({
  /// A reference to CloudExadataInfrastructure resource
  final pulumi.Input<String?>? cloudExadataInfrastructure,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// (Required)
  final pulumi.Input<String?>? location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The total storage to be allocated to Exascale in GBs.
  final pulumi.Input<int?>? totalStorageSizeGb,

  /// Storage size needed for VM storage on Exascale in GBs.
  final pulumi.Input<int?>? totalVmStorageSizeGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudExadataInfrastructure': ?cloudExadataInfrastructure,
      'deletionPolicy': ?deletionPolicy,
      'location': ?location,
      'project': ?project,
      'totalStorageSizeGb': ?totalStorageSizeGb,
      'totalVmStorageSizeGb': ?totalVmStorageSizeGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudExadataInfrastructure: pulumi.decodeOptionalInput(
        map['cloudExadataInfrastructure'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      totalStorageSizeGb: pulumi.decodeOptionalInput(
        map['totalStorageSizeGb'],
        pulumi.decodeInt,
      ),
      totalVmStorageSizeGb: pulumi.decodeOptionalInput(
        map['totalVmStorageSizeGb'],
        pulumi.decodeInt,
      ),
    );
  }
}
