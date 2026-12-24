// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipconfig_details_response.dart';

/// Hyper V VM network details.
class VMNicDetailsResponse {
  /// A value indicating whether the NIC has accelerated networking enabled.
  final pulumi.Input<bool?>? enableAcceleratedNetworkingOnRecovery;

  /// Whether the TFO NIC has accelerated networking enabled.
  final pulumi.Input<bool?>? enableAcceleratedNetworkingOnTfo;

  /// The IP configurations of the NIC.
  final pulumi.Input<List<IPConfigDetailsResponse>?>? ipConfigs;

  /// The nic Id.
  final pulumi.Input<String?>? nicId;

  /// The id of the NSG associated with the NIC.
  final pulumi.Input<String?>? recoveryNetworkSecurityGroupId;

  /// The name of the NIC to be used when creating target NICs.
  final pulumi.Input<String?>? recoveryNicName;

  /// The resource group of the NIC to be used when creating target NICs.
  final pulumi.Input<String?>? recoveryNicResourceGroupName;

  /// Recovery VM network Id.
  final pulumi.Input<String?>? recoveryVMNetworkId;

  /// The replica nic Id.
  final pulumi.Input<String?>? replicaNicId;

  /// A value indicating whether an existing NIC is allowed to be reused during failover subject to availability.
  final pulumi.Input<bool?>? reuseExistingNic;

  /// Selection type for failover.
  final pulumi.Input<String?>? selectionType;

  /// The source nic ARM Id.
  final pulumi.Input<String?>? sourceNicArmId;

  /// Target NIC name.
  final pulumi.Input<String?>? targetNicName;

  /// The NSG to be used by NIC during test failover.
  final pulumi.Input<String?>? tfoNetworkSecurityGroupId;

  /// The name of the NIC to be used when creating target NICs in TFO.
  final pulumi.Input<String?>? tfoRecoveryNicName;

  /// The resource group of the NIC to be used when creating target NICs in TFO.
  final pulumi.Input<String?>? tfoRecoveryNicResourceGroupName;

  /// A value indicating whether an existing NIC is allowed to be reused during test failover subject to availability.
  final pulumi.Input<bool?>? tfoReuseExistingNic;

  /// The network to be used by NIC during test failover.
  final pulumi.Input<String?>? tfoVMNetworkId;

  /// VM network name.
  final pulumi.Input<String?>? vMNetworkName;

  /// Creates a new [VMNicDetailsResponse].
  /// [enableAcceleratedNetworkingOnRecovery] A value indicating whether the NIC has accelerated networking enabled.
  /// [enableAcceleratedNetworkingOnTfo] Whether the TFO NIC has accelerated networking enabled.
  /// [ipConfigs] The IP configurations of the NIC.
  /// [nicId] The nic Id.
  /// [recoveryNetworkSecurityGroupId] The id of the NSG associated with the NIC.
  /// [recoveryNicName] The name of the NIC to be used when creating target NICs.
  /// [recoveryNicResourceGroupName] The resource group of the NIC to be used when creating target NICs.
  /// [recoveryVMNetworkId] Recovery VM network Id.
  /// [replicaNicId] The replica nic Id.
  /// [reuseExistingNic] A value indicating whether an existing NIC is allowed to be reused during failover subject to availability.
  /// [selectionType] Selection type for failover.
  /// [sourceNicArmId] The source nic ARM Id.
  /// [targetNicName] Target NIC name.
  /// [tfoNetworkSecurityGroupId] The NSG to be used by NIC during test failover.
  /// [tfoRecoveryNicName] The name of the NIC to be used when creating target NICs in TFO.
  /// [tfoRecoveryNicResourceGroupName] The resource group of the NIC to be used when creating target NICs in TFO.
  /// [tfoReuseExistingNic] A value indicating whether an existing NIC is allowed to be reused during test failover subject to availability.
  /// [tfoVMNetworkId] The network to be used by NIC during test failover.
  /// [vMNetworkName] VM network name.
  new({
    this.enableAcceleratedNetworkingOnRecovery,
    this.enableAcceleratedNetworkingOnTfo,
    this.ipConfigs,
    this.nicId,
    this.recoveryNetworkSecurityGroupId,
    this.recoveryNicName,
    this.recoveryNicResourceGroupName,
    this.recoveryVMNetworkId,
    this.replicaNicId,
    pulumi.Input<bool?>? reuseExistingNic,
    this.selectionType,
    this.sourceNicArmId,
    this.targetNicName,
    this.tfoNetworkSecurityGroupId,
    this.tfoRecoveryNicName,
    this.tfoRecoveryNicResourceGroupName,
    pulumi.Input<bool?>? tfoReuseExistingNic,
    this.tfoVMNetworkId,
    this.vMNetworkName,
  }) : reuseExistingNic = reuseExistingNic ?? pulumi.Input.fromValue(false),
       tfoReuseExistingNic =
           tfoReuseExistingNic ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableAcceleratedNetworkingOnRecovery':
          ?enableAcceleratedNetworkingOnRecovery,
      'enableAcceleratedNetworkingOnTfo': ?enableAcceleratedNetworkingOnTfo,
      'ipConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<IPConfigDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            ipConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  IPConfigDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nicId': ?nicId,
      'recoveryNetworkSecurityGroupId': ?recoveryNetworkSecurityGroupId,
      'recoveryNicName': ?recoveryNicName,
      'recoveryNicResourceGroupName': ?recoveryNicResourceGroupName,
      'recoveryVMNetworkId': ?recoveryVMNetworkId,
      'replicaNicId': ?replicaNicId,
      'reuseExistingNic': ?reuseExistingNic,
      'selectionType': ?selectionType,
      'sourceNicArmId': ?sourceNicArmId,
      'targetNicName': ?targetNicName,
      'tfoNetworkSecurityGroupId': ?tfoNetworkSecurityGroupId,
      'tfoRecoveryNicName': ?tfoRecoveryNicName,
      'tfoRecoveryNicResourceGroupName': ?tfoRecoveryNicResourceGroupName,
      'tfoReuseExistingNic': ?tfoReuseExistingNic,
      'tfoVMNetworkId': ?tfoVMNetworkId,
      'vMNetworkName': ?vMNetworkName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableAcceleratedNetworkingOnRecovery: pulumi.decodeOptionalInput(
        map['enableAcceleratedNetworkingOnRecovery'],
        pulumi.decodeBool,
      ),
      enableAcceleratedNetworkingOnTfo: pulumi.decodeOptionalInput(
        map['enableAcceleratedNetworkingOnTfo'],
        pulumi.decodeBool,
      ),
      ipConfigs: pulumi.decodeOptionalInput(
        map['ipConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, IPConfigDetailsResponse.fromMap),
      ),
      nicId: pulumi.decodeOptionalInput(map['nicId'], pulumi.decodeString),
      recoveryNetworkSecurityGroupId: pulumi.decodeOptionalInput(
        map['recoveryNetworkSecurityGroupId'],
        pulumi.decodeString,
      ),
      recoveryNicName: pulumi.decodeOptionalInput(
        map['recoveryNicName'],
        pulumi.decodeString,
      ),
      recoveryNicResourceGroupName: pulumi.decodeOptionalInput(
        map['recoveryNicResourceGroupName'],
        pulumi.decodeString,
      ),
      recoveryVMNetworkId: pulumi.decodeOptionalInput(
        map['recoveryVMNetworkId'],
        pulumi.decodeString,
      ),
      replicaNicId: pulumi.decodeOptionalInput(
        map['replicaNicId'],
        pulumi.decodeString,
      ),
      reuseExistingNic: pulumi.decodeOptionalInput(
        map['reuseExistingNic'],
        pulumi.decodeBool,
      ),
      selectionType: pulumi.decodeOptionalInput(
        map['selectionType'],
        pulumi.decodeString,
      ),
      sourceNicArmId: pulumi.decodeOptionalInput(
        map['sourceNicArmId'],
        pulumi.decodeString,
      ),
      targetNicName: pulumi.decodeOptionalInput(
        map['targetNicName'],
        pulumi.decodeString,
      ),
      tfoNetworkSecurityGroupId: pulumi.decodeOptionalInput(
        map['tfoNetworkSecurityGroupId'],
        pulumi.decodeString,
      ),
      tfoRecoveryNicName: pulumi.decodeOptionalInput(
        map['tfoRecoveryNicName'],
        pulumi.decodeString,
      ),
      tfoRecoveryNicResourceGroupName: pulumi.decodeOptionalInput(
        map['tfoRecoveryNicResourceGroupName'],
        pulumi.decodeString,
      ),
      tfoReuseExistingNic: pulumi.decodeOptionalInput(
        map['tfoReuseExistingNic'],
        pulumi.decodeBool,
      ),
      tfoVMNetworkId: pulumi.decodeOptionalInput(
        map['tfoVMNetworkId'],
        pulumi.decodeString,
      ),
      vMNetworkName: pulumi.decodeOptionalInput(
        map['vMNetworkName'],
        pulumi.decodeString,
      ),
    );
  }
}
