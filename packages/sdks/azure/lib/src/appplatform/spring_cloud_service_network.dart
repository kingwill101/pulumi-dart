// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpringCloudServiceNetwork({
  /// Specifies the Name of the resource group containing network resources of Azure Spring Cloud Apps. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? appNetworkResourceGroup,

  /// Specifies the ID of the Subnet which should host the Spring Boot Applications deployed in this Spring Cloud Service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> appSubnetId,

  /// A list of (at least 3) CIDR ranges (at least /16) which are used to host the Spring Cloud infrastructure, which must not overlap with any existing CIDR ranges in the Subnet. Changing this forces a new resource to be created.
  required final pulumi.Input<List<String>> cidrRanges,

  /// Specifies the egress traffic type of the Spring Cloud Service. Possible values are `loadBalancer` and `userDefinedRouting`. Defaults to `loadBalancer`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? outboundType,

  /// Ingress read time out in seconds.
  final pulumi.Input<int?>? readTimeoutSeconds,

  /// Specifies the Name of the resource group containing network resources of Azure Spring Cloud Service Runtime. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? serviceRuntimeNetworkResourceGroup,

  /// Specifies the ID of the Subnet where the Service Runtime components of the Spring Cloud Service will exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> serviceRuntimeSubnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appNetworkResourceGroup': ?appNetworkResourceGroup,
      'appSubnetId': appSubnetId,
      'cidrRanges': cidrRanges,
      'outboundType': ?outboundType,
      'readTimeoutSeconds': ?readTimeoutSeconds,
      'serviceRuntimeNetworkResourceGroup': ?serviceRuntimeNetworkResourceGroup,
      'serviceRuntimeSubnetId': serviceRuntimeSubnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appNetworkResourceGroup: pulumi.decodeOptionalInput(
        map['appNetworkResourceGroup'],
        pulumi.decodeString,
      ),
      appSubnetId: pulumi.decodeInput(map['appSubnetId'], pulumi.decodeString),
      cidrRanges: pulumi.decodeInput(
        map['cidrRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      outboundType: pulumi.decodeOptionalInput(
        map['outboundType'],
        pulumi.decodeString,
      ),
      readTimeoutSeconds: pulumi.decodeOptionalInput(
        map['readTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      serviceRuntimeNetworkResourceGroup: pulumi.decodeOptionalInput(
        map['serviceRuntimeNetworkResourceGroup'],
        pulumi.decodeString,
      ),
      serviceRuntimeSubnetId: pulumi.decodeInput(
        map['serviceRuntimeSubnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
