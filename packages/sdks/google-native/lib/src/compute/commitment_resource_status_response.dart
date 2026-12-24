// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'commitment_resource_status_cancellation_information_response.dart';

/// [Output Only] Contains output only fields.
class const CommitmentResourceStatusResponse({
  /// An optional, contains all the needed information of cancellation.
  required final pulumi.Input<
    CommitmentResourceStatusCancellationInformationResponse
  >
  cancellationInformation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cancellationInformation':
          pulumi.Input.mapInputValue<
            CommitmentResourceStatusCancellationInformationResponse,
            Map<String, dynamic>
          >(cancellationInformation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cancellationInformation: pulumi.decodeObjectInput(
        map['cancellationInformation'],
        CommitmentResourceStatusCancellationInformationResponse.fromMap,
      ),
    );
  }
}
