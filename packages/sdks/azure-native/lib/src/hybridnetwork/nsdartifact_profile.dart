// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'referenced_resource.dart';

/// Artifact profile properties.
class const NSDArtifactProfile({
  /// Artifact name.
  final pulumi.Input<String?>? artifactName,

  /// The artifact store resource id
  final pulumi.Input<ReferencedResource?>? artifactStoreReference,

  /// Artifact version.
  final pulumi.Input<String?>? artifactVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactName': ?artifactName,
      'artifactStoreReference':
          ?pulumi.Input.mapOptionalInputValue<
            ReferencedResource,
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
        ReferencedResource.fromMap,
      ),
      artifactVersion: pulumi.decodeOptionalInput(
        map['artifactVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
