// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipaddress_provisioning_type.dart';

/// The public IP Address configuration of the networking configuration of a Pool.
class const PublicIPAddressConfiguration({
  /// The number of IPs specified here limits the maximum size of the Pool - 100 dedicated nodes or 100 Spot/low-priority nodes can be allocated for each public IP. For example, a pool needing 250 dedicated VMs would need at least 3 public IPs specified. Each element of this collection is of the form: /subscriptions/{subscription}/resourceGroups/{group}/providers/Microsoft.Network/publicIPAddresses/{ip}.
  final pulumi.Input<List<String>?>? ipAddressIds,

  /// The default value is BatchManaged
  final pulumi.Input<IPAddressProvisioningType?>? provision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddressIds': ?ipAddressIds,
      'provision':
          ?pulumi.Input.mapOptionalInputValue<
            IPAddressProvisioningType,
            String
          >(provision, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddressIds: pulumi.decodeOptionalInput(
        map['ipAddressIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provision: pulumi.decodeEnumOptionalInput(
        map['provision'],
        IPAddressProvisioningType.fromValue,
      ),
    );
  }
}
