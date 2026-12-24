// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'input_endpoint_response.dart';

/// Azure to Azure VM synced configuration details.
class const AzureToAzureVmSyncedConfigDetailsResponse({
  /// The Azure VM input endpoints.
  final pulumi.Input<List<InputEndpointResponse>?>? inputEndpoints,

  /// The Azure VM tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<InputEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            inputEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  InputEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputEndpoints: pulumi.decodeOptionalInput(
        map['inputEndpoints'],
        (value) =>
            pulumi.decodeObjectList(value, InputEndpointResponse.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
