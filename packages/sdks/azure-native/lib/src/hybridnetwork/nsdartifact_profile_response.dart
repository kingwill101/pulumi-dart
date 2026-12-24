// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'referenced_resource_response.dart';

/// Artifact profile properties.
class const NSDArtifactProfileResponse({
  /// Artifact name.
  final pulumi.Input<String?>? artifactName,

  /// The artifact store resource id
  final pulumi.Input<ReferencedResourceResponse?>? artifactStoreReference,

  /// Artifact version.
  final pulumi.Input<String?>? artifactVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactName': ?artifactName,
      'artifactStoreReference':
          ?pulumi.Input.mapOptionalInputValue<
            ReferencedResourceResponse,
            Map<String, dynamic>
          >(artifactStoreReference, (value) => value.toMap()),
      'artifactVersion': ?artifactVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactName: pulumi.decodeOptionalInput(
        map['artifactName'],
        pulumi.decodeString,
      ),
      artifactStoreReference: pulumi.decodeOptionalObjectInput(
        map['artifactStoreReference'],
        ReferencedResourceResponse.fromMap,
      ),
      artifactVersion: pulumi.decodeOptionalInput(
        map['artifactVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
