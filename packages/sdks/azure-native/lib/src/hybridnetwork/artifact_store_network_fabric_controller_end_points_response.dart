// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'referenced_resource_response.dart';

/// List of network fabric controller ids.
class const ArtifactStoreNetworkFabricControllerEndPointsResponse({
  /// list of network fabric controllers.
  final pulumi.Input<List<ReferencedResourceResponse>?>?
  networkFabricControllerIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkFabricControllerIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReferencedResourceResponse>,
            List<Map<String, dynamic>>
          >(
            networkFabricControllerIds,
            (value) =>
                pulumi.Input.encodeList<
                  ReferencedResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkFabricControllerIds: pulumi.decodeOptionalInput(
        map['networkFabricControllerIds'],
        (value) =>
            pulumi.decodeObjectList(value, ReferencedResourceResponse.fromMap),
      ),
    );
  }
}
