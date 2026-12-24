// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_oci_artifact_entry_response.dart';

/// Azure container registry configuration information
class const FhirServiceAcrConfigurationResponse({
  /// The list of the Azure container registry login servers.
  final pulumi.Input<List<String>?>? loginServers,

  /// The list of Open Container Initiative (OCI) artifacts.
  final pulumi.Input<List<ServiceOciArtifactEntryResponse>?>? ociArtifacts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loginServers': ?loginServers,
      'ociArtifacts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceOciArtifactEntryResponse>,
            List<Map<String, dynamic>>
          >(
            ociArtifacts,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceOciArtifactEntryResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loginServers: pulumi.decodeOptionalInput(
        map['loginServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ociArtifacts: pulumi.decodeOptionalInput(
        map['ociArtifacts'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceOciArtifactEntryResponse.fromMap,
        ),
      ),
    );
  }
}
