// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'artifact_objects_response.dart';
import 'maven_artifact_response.dart';
import 'npm_package_response.dart';
import 'python_package_response.dart';

/// Artifacts produced by a build that should be uploaded upon successful completion of all build steps.
class const ArtifactsResponse({
  /// A list of images to be pushed upon the successful completion of all build steps. The images will be pushed using the builder service account's credentials. The digests of the pushed images will be stored in the Build resource's results field. If any of the images fail to be pushed, the build is marked FAILURE.
  required final pulumi.Input<List<String>> images,

  /// A list of Maven artifacts to be uploaded to Artifact Registry upon successful completion of all build steps. Artifacts in the workspace matching specified paths globs will be uploaded to the specified Artifact Registry repository using the builder service account's credentials. If any artifacts fail to be pushed, the build is marked FAILURE.
  required final pulumi.Input<List<MavenArtifactResponse>> mavenArtifacts,

  /// A list of npm packages to be uploaded to Artifact Registry upon successful completion of all build steps. Npm packages in the specified paths will be uploaded to the specified Artifact Registry repository using the builder service account's credentials. If any packages fail to be pushed, the build is marked FAILURE.
  required final pulumi.Input<List<NpmPackageResponse>> npmPackages,

  /// A list of objects to be uploaded to Cloud Storage upon successful completion of all build steps. Files in the workspace matching specified paths globs will be uploaded to the specified Cloud Storage location using the builder service account's credentials. The location and generation of the uploaded objects will be stored in the Build resource's results field. If any objects fail to be pushed, the build is marked FAILURE.
  required final pulumi.Input<ArtifactObjectsResponse> objects,

  /// A list of Python packages to be uploaded to Artifact Registry upon successful completion of all build steps. The build service account credentials will be used to perform the upload. If any objects fail to be pushed, the build is marked FAILURE.
  required final pulumi.Input<List<PythonPackageResponse>> pythonPackages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'images': images,
      'mavenArtifacts':
          pulumi.Input.mapInputValue<
            List<MavenArtifactResponse>,
            List<Map<String, dynamic>>
          >(
            mavenArtifacts,
            (value) =>
                pulumi.Input.encodeList<
                  MavenArtifactResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'npmPackages':
          pulumi.Input.mapInputValue<
            List<NpmPackageResponse>,
            List<Map<String, dynamic>>
          >(
            npmPackages,
            (value) =>
                pulumi.Input.encodeList<
                  NpmPackageResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'objects':
          pulumi.Input.mapInputValue<
            ArtifactObjectsResponse,
            Map<String, dynamic>
          >(objects, (value) => value.toMap()),
      'pythonPackages':
          pulumi.Input.mapInputValue<
            List<PythonPackageResponse>,
            List<Map<String, dynamic>>
          >(
            pythonPackages,
            (value) =>
                pulumi.Input.encodeList<
                  PythonPackageResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      images: pulumi.decodeInput(
        map['images'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mavenArtifacts: pulumi.decodeInput(
        map['mavenArtifacts'],
        (value) =>
            pulumi.decodeObjectList(value, MavenArtifactResponse.fromMap),
      ),
      npmPackages: pulumi.decodeInput(
        map['npmPackages'],
        (value) => pulumi.decodeObjectList(value, NpmPackageResponse.fromMap),
      ),
      objects: pulumi.decodeObjectInput(
        map['objects'],
        ArtifactObjectsResponse.fromMap,
      ),
      pythonPackages: pulumi.decodeInput(
        map['pythonPackages'],
        (value) =>
            pulumi.decodeObjectList(value, PythonPackageResponse.fromMap),
      ),
    );
  }
}
