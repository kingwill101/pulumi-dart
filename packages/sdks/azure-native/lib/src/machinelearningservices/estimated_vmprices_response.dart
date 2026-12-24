// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'estimated_vmprice_response.dart';

/// The estimated price info for using a VM.
class const EstimatedVMPricesResponse({
  /// Three lettered code specifying the currency of the VM price. Example: USD
  required final pulumi.Input<String> billingCurrency,

  /// The unit of time measurement for the specified VM price. Example: OneHour
  required final pulumi.Input<String> unitOfMeasure,

  /// The list of estimated prices for using a VM of a particular OS type, tier, etc.
  required final pulumi.Input<List<EstimatedVMPriceResponse>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingCurrency': billingCurrency,
      'unitOfMeasure': unitOfMeasure,
      'values':
          pulumi.Input.mapInputValue<
            List<EstimatedVMPriceResponse>,
            List<Map<String, dynamic>>
          >(
            values,
            (value) =>
                pulumi.Input.encodeList<
                  EstimatedVMPriceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingCurrency: pulumi.decodeInput(
        map['billingCurrency'],
        pulumi.decodeString,
      ),
      unitOfMeasure: pulumi.decodeInput(
        map['unitOfMeasure'],
        pulumi.decodeString,
      ),
      values: pulumi.decodeInput(
        map['values'],
        (value) =>
            pulumi.decodeObjectList(value, EstimatedVMPriceResponse.fromMap),
      ),
    );
  }
}
