// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_received_license_consumption_configuration_borrow_configuration.dart';
import 'get_received_license_consumption_configuration_provisional_configuration.dart';

class const GetReceivedLicenseConsumptionConfiguration({
  /// Details about a borrow configuration. Detailed below
  required final pulumi.Input<
    List<GetReceivedLicenseConsumptionConfigurationBorrowConfiguration>
  >
  borrowConfigurations,

  /// Details about a provisional configuration. Detailed below
  required final pulumi.Input<
    List<GetReceivedLicenseConsumptionConfigurationProvisionalConfiguration>
  >
  provisionalConfigurations,
  required final pulumi.Input<String> renewType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'borrowConfigurations':
          pulumi.Input.mapInputValue<
            List<GetReceivedLicenseConsumptionConfigurationBorrowConfiguration>,
            List<Map<String, dynamic>>
          >(
            borrowConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetReceivedLicenseConsumptionConfigurationBorrowConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisionalConfigurations':
          pulumi.Input.mapInputValue<
            List<
              GetReceivedLicenseConsumptionConfigurationProvisionalConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            provisionalConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetReceivedLicenseConsumptionConfigurationProvisionalConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'renewType': renewType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      borrowConfigurations: pulumi.decodeInput(
        map['borrowConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReceivedLicenseConsumptionConfigurationBorrowConfiguration.fromMap,
        ),
      ),
      provisionalConfigurations: pulumi.decodeInput(
        map['provisionalConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReceivedLicenseConsumptionConfigurationProvisionalConfiguration
              .fromMap,
        ),
      ),
      renewType: pulumi.decodeInput(map['renewType'], pulumi.decodeString),
    );
  }
}
