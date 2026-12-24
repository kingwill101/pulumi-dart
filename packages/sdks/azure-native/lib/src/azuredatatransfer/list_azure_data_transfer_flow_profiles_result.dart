// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_profile_metadata_response.dart';

/// Result data returned by listAzureDataTransferFlowProfiles.
class const ListAzureDataTransferFlowProfilesResult({
  /// FlowProfileMetadata array.
  final List<FlowProfileMetadataResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            FlowProfileMetadataResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptional(
        map['value'],
        (value) =>
            pulumi.decodeObjectList(value, FlowProfileMetadataResponse.fromMap),
      ),
    );
  }
}
