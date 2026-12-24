// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asset_endpoint_profile_status_error_response.dart';

/// Defines the asset endpoint profile status properties.
class const AssetEndpointProfileStatusResponse({
  /// Array object to transfer and persist errors that originate from the Edge.
  required final pulumi.Input<List<AssetEndpointProfileStatusErrorResponse>>
  errors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errors':
          pulumi.Input.mapInputValue<
            List<AssetEndpointProfileStatusErrorResponse>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  AssetEndpointProfileStatusErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errors: pulumi.decodeInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(
          value,
          AssetEndpointProfileStatusErrorResponse.fromMap,
        ),
      ),
    );
  }
}
