// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'transfer_configuration_response_transfer_all_details.dart';
import 'transfer_configuration_response_transfer_filter_details.dart';

/// Configuration for defining the transfer of data.
class const TransferConfigurationResponse({
  /// Map of filter type and the details to transfer all data. This field is required only if the TransferConfigurationType is given as TransferAll
  final pulumi.Input<TransferConfigurationResponseTransferAllDetails?>?
  transferAllDetails,

  /// Type of the configuration for transfer.
  required final pulumi.Input<String> transferConfigurationType,

  /// Map of filter type and the details to filter. This field is required only if the TransferConfigurationType is given as TransferUsingFilter.
  final pulumi.Input<TransferConfigurationResponseTransferFilterDetails?>?
  transferFilterDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'transferAllDetails':
          ?pulumi.Input.mapOptionalInputValue<
            TransferConfigurationResponseTransferAllDetails,
            Map<String, dynamic>
          >(transferAllDetails, (value) => value.toMap()),
      'transferConfigurationType': transferConfigurationType,
      'transferFilterDetails':
          ?pulumi.Input.mapOptionalInputValue<
            TransferConfigurationResponseTransferFilterDetails,
            Map<String, dynamic>
          >(transferFilterDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      transferAllDetails: pulumi.decodeOptionalObjectInput(
        map['transferAllDetails'],
        TransferConfigurationResponseTransferAllDetails.fromMap,
      ),
      transferConfigurationType: pulumi.decodeInput(
        map['transferConfigurationType'],
        pulumi.decodeString,
      ),
      transferFilterDetails: pulumi.decodeOptionalObjectInput(
        map['transferFilterDetails'],
        TransferConfigurationResponseTransferFilterDetails.fromMap,
      ),
    );
  }
}
