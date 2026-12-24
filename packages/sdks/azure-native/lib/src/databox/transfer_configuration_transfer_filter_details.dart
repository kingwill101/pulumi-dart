// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'transfer_filter_details.dart';

/// Map of filter type and the details to filter. This field is required only if the TransferConfigurationType is given as TransferUsingFilter.
class const TransferConfigurationTransferFilterDetails({
  /// Details of the filtering the transfer of data.
  final pulumi.Input<TransferFilterDetails?>? include,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'include':
          ?pulumi.Input.mapOptionalInputValue<
            TransferFilterDetails,
            Map<String, dynamic>
          >(include, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      include: pulumi.decodeOptionalObjectInput(
        map['include'],
        TransferFilterDetails.fromMap,
      ),
    );
  }
}
