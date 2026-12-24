// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A collective group of information about the record set information.
class const RecordSetResponse({
  /// Fqdn that resolves to private endpoint ip address.
  final pulumi.Input<String?>? fqdn,

  /// The private ip address of the private endpoint.
  final pulumi.Input<List<String>?>? ipAddresses,

  /// The provisioning state of the recordset.
  required final pulumi.Input<String> provisioningState,

  /// Recordset name.
  final pulumi.Input<String?>? recordSetName,

  /// Resource record type.
  final pulumi.Input<String?>? recordType,

  /// Recordset time to live.
  final pulumi.Input<int?>? ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fqdn': ?fqdn,
      'ipAddresses': ?ipAddresses,
      'provisioningState': provisioningState,
      'recordSetName': ?recordSetName,
      'recordType': ?recordType,
      'ttl': ?ttl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      ipAddresses: pulumi.decodeOptionalInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      recordSetName: pulumi.decodeOptionalInput(
        map['recordSetName'],
        pulumi.decodeString,
      ),
      recordType: pulumi.decodeOptionalInput(
        map['recordType'],
        pulumi.decodeString,
      ),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeInt),
    );
  }
}
