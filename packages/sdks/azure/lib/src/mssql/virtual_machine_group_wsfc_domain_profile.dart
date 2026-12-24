// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachineGroupWsfcDomainProfile({
  /// The account name used for creating cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? clusterBootstrapAccountName,

  /// The account name used for operating cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? clusterOperatorAccountName,

  /// The subnet type of the SQL Virtual Machine cluster. Possible values are `MultiSubnet` and `SingleSubnet`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> clusterSubnetType,

  /// The fully qualified name of the domain. Changing this forces a new resource to be created.
  required final pulumi.Input<String> fqdn,

  /// The organizational Unit path in which the nodes and cluster will be present. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? organizationalUnitPath,

  /// The account name under which SQL service will run on all participating SQL virtual machines in the cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sqlServiceAccountName,

  /// The primary key of the Storage Account.
  final pulumi.Input<String?>? storageAccountPrimaryKey,

  /// The SAS URL to the Storage Container of the witness storage account. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageAccountUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterBootstrapAccountName': ?clusterBootstrapAccountName,
      'clusterOperatorAccountName': ?clusterOperatorAccountName,
      'clusterSubnetType': clusterSubnetType,
      'fqdn': fqdn,
      'organizationalUnitPath': ?organizationalUnitPath,
      'sqlServiceAccountName': ?sqlServiceAccountName,
      'storageAccountPrimaryKey': ?storageAccountPrimaryKey,
      'storageAccountUrl': ?storageAccountUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterBootstrapAccountName: pulumi.decodeOptionalInput(
        map['clusterBootstrapAccountName'],
        pulumi.decodeString,
      ),
      clusterOperatorAccountName: pulumi.decodeOptionalInput(
        map['clusterOperatorAccountName'],
        pulumi.decodeString,
      ),
      clusterSubnetType: pulumi.decodeInput(
        map['clusterSubnetType'],
        pulumi.decodeString,
      ),
      fqdn: pulumi.decodeInput(map['fqdn'], pulumi.decodeString),
      organizationalUnitPath: pulumi.decodeOptionalInput(
        map['organizationalUnitPath'],
        pulumi.decodeString,
      ),
      sqlServiceAccountName: pulumi.decodeOptionalInput(
        map['sqlServiceAccountName'],
        pulumi.decodeString,
      ),
      storageAccountPrimaryKey: pulumi.decodeOptionalInput(
        map['storageAccountPrimaryKey'],
        pulumi.decodeString,
      ),
      storageAccountUrl: pulumi.decodeOptionalInput(
        map['storageAccountUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
