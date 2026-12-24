import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ClusterIssueCode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  accessDenied("AccessDenied"),
  clusterUnreachable("ClusterUnreachable"),
  configurationConflict("ConfigurationConflict"),
  ec2SecurityGroupNotFound("Ec2SecurityGroupNotFound"),
  ec2ServiceNotSubscribed("Ec2ServiceNotSubscribed"),
  ec2SubnetNotFound("Ec2SubnetNotFound"),
  iamRoleNotFound("IamRoleNotFound"),
  insufficientFreeAddresses("InsufficientFreeAddresses"),
  internalFailure("InternalFailure"),
  kmsGrantRevoked("KmsGrantRevoked"),
  kmsKeyDisabled("KmsKeyDisabled"),
  kmsKeyMarkedForDeletion("KmsKeyMarkedForDeletion"),
  kmsKeyNotFound("KmsKeyNotFound"),
  other("Other"),
  resourceLimitExceeded("ResourceLimitExceeded"),
  resourceNotFound("ResourceNotFound"),
  stsRegionalEndpointDisabled("StsRegionalEndpointDisabled"),
  unsupportedVersion("UnsupportedVersion"),
  vpcNotFound("VpcNotFound");

  static ClusterIssueCode fromValue(String value) => switch (value) {
    "AccessDenied" => .accessDenied,
    "ClusterUnreachable" => .clusterUnreachable,
    "ConfigurationConflict" => .configurationConflict,
    "Ec2SecurityGroupNotFound" => .ec2SecurityGroupNotFound,
    "Ec2ServiceNotSubscribed" => .ec2ServiceNotSubscribed,
    "Ec2SubnetNotFound" => .ec2SubnetNotFound,
    "IamRoleNotFound" => .iamRoleNotFound,
    "InsufficientFreeAddresses" => .insufficientFreeAddresses,
    "InternalFailure" => .internalFailure,
    "KmsGrantRevoked" => .kmsGrantRevoked,
    "KmsKeyDisabled" => .kmsKeyDisabled,
    "KmsKeyMarkedForDeletion" => .kmsKeyMarkedForDeletion,
    "KmsKeyNotFound" => .kmsKeyNotFound,
    "Other" => .other,
    "ResourceLimitExceeded" => .resourceLimitExceeded,
    "ResourceNotFound" => .resourceNotFound,
    "StsRegionalEndpointDisabled" => .stsRegionalEndpointDisabled,
    "UnsupportedVersion" => .unsupportedVersion,
    "VpcNotFound" => .vpcNotFound,
    _ => throw ArgumentError('Unknown ClusterIssueCode value: $value'),
  };
}
