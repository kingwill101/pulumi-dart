// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'artifact_hashes.dart';

class const GrafeasV1beta1IntotoArtifact({
  final pulumi.Input<ArtifactHashes?>? hashes,
  final pulumi.Input<String?>? resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hashes':
          ?pulumi.Input.mapOptionalInputValue<
            ArtifactHashes,
            Map<String, dynamic>
          >(hashes, (value) => value.toMap()),
      'resourceUri': ?resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hashes: pulumi.decodeOptionalObjectInput(
        map['hashes'],
        ArtifactHashes.fromMap,
      ),
      resourceUri: pulumi.decodeOptionalInput(
        map['resourceUri'],
        pulumi.decodeString,
      ),
    );
  }
}
