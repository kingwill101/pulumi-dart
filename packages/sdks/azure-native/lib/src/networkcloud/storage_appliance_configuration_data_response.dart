// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'administrative_credentials_response.dart';

class const StorageApplianceConfigurationDataResponse({
  /// The credentials of the administrative interface on this storage appliance. The password field is expected to be an Azure Key Vault key URL. Until the cluster is converted to utilize managed identity by setting the secret archive settings, the actual password value should be provided instead.
  required final pulumi.Input<AdministrativeCredentialsResponse>
  adminCredentials,

  /// The slot that storage appliance is in the rack based on the BOM configuration.
  required final pulumi.Input<double> rackSlot,

  /// The serial number of the appliance.
  required final pulumi.Input<String> serialNumber,

  /// The user-provided name for the storage appliance that will be created from this specification.
  final pulumi.Input<String?>? storageApplianceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminCredentials':
          pulumi.Input.mapInputValue<
            AdministrativeCredentialsResponse,
            Map<String, dynamic>
          >(adminCredentials, (value) => value.toMap()),
      'rackSlot': rackSlot,
      'serialNumber': serialNumber,
      'storageApplianceName': ?storageApplianceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminCredentials: pulumi.decodeObjectInput(
        map['adminCredentials'],
        AdministrativeCredentialsResponse.fromMap,
      ),
      rackSlot: pulumi.decodeInput(map['rackSlot'], pulumi.decodeNumber),
      serialNumber: pulumi.decodeInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      storageApplianceName: pulumi.decodeOptionalInput(
        map['storageApplianceName'],
        pulumi.decodeString,
      ),
    );
  }
}
