// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'artifact_hashes_response.dart';

class const GrafeasV1beta1IntotoArtifactResponse({
  required final pulumi.Input<ArtifactHashesResponse> hashes,
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hashes':
          pulumi.Input.mapInputValue<
            ArtifactHashesResponse,
            Map<String, dynamic>
          >(hashes, (value) => value.toMap()),
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hashes: pulumi.decodeObjectInput(
        map['hashes'],
        ArtifactHashesResponse.fromMap,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
