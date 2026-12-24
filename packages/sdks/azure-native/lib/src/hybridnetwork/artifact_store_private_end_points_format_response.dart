// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'referenced_resource_response.dart';

/// List of manual private endpoints.
class const ArtifactStorePrivateEndPointsFormatResponse({
  /// list of private endpoints.
  final pulumi.Input<List<ReferencedResourceResponse>?>?
  manualPrivateEndPointConnections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'manualPrivateEndPointConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReferencedResourceResponse>,
            List<Map<String, dynamic>>
          >(
            manualPrivateEndPointConnections,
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
      manualPrivateEndPointConnections: pulumi.decodeOptionalInput(
        map['manualPrivateEndPointConnections'],
        (value) =>
            pulumi.decodeObjectList(value, ReferencedResourceResponse.fromMap),
      ),
    );
  }
}
