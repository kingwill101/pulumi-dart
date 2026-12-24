// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'transfer_all_details_response.dart';

/// Map of filter type and the details to transfer all data. This field is required only if the TransferConfigurationType is given as TransferAll
class const TransferConfigurationResponseTransferAllDetails({
  /// Details to transfer all data.
  final pulumi.Input<TransferAllDetailsResponse?>? include,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'include':
          ?pulumi.Input.mapOptionalInputValue<
            TransferAllDetailsResponse,
            Map<String, dynamic>
          >(include, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      include: pulumi.decodeOptionalObjectInput(
        map['include'],
        TransferAllDetailsResponse.fromMap,
      ),
    );
  }
}
