// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterClusterProfile({
  /// The custom domain for the cluster. For more info, see [Prepare a custom domain for your cluster](https://docs.microsoft.com/azure/openshift/tutorial-create-cluster#prepare-a-custom-domain-for-your-cluster-optional). Changing this forces a new resource to be created.
  required final pulumi.Input<String> domain,

  /// Whether Federal Information Processing Standard (FIPS) validated cryptographic modules are used. Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? fipsEnabled,

  /// The name of a Resource Group which will be created to host VMs of Azure Red Hat OpenShift Cluster. The value cannot contain uppercase characters. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? managedResourceGroupName,

  /// The Red Hat pull secret for the cluster. For more info, see [Get a Red Hat pull secret](https://learn.microsoft.com/azure/openshift/tutorial-create-cluster#get-a-red-hat-pull-secret-optional). Changing this forces a new resource to be created.
  final pulumi.Input<String?>? pullSecret,

  /// The resource group that the cluster profile is attached to.
  final pulumi.Input<String?>? resourceGroupId,

  /// The version of the OpenShift cluster. Available versions can be found with the Azure CLI command `az aro get-versions --location &lt;region&gt;`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': domain,
      'fipsEnabled': ?fipsEnabled,
      'managedResourceGroupName': ?managedResourceGroupName,
      'pullSecret': ?pullSecret,
      'resourceGroupId': ?resourceGroupId,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      fipsEnabled: pulumi.decodeOptionalInput(
        map['fipsEnabled'],
        pulumi.decodeBool,
      ),
      managedResourceGroupName: pulumi.decodeOptionalInput(
        map['managedResourceGroupName'],
        pulumi.decodeString,
      ),
      pullSecret: pulumi.decodeOptionalInput(
        map['pullSecret'],
        pulumi.decodeString,
      ),
      resourceGroupId: pulumi.decodeOptionalInput(
        map['resourceGroupId'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
