// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'built_image_response.dart';
import 'time_span_response.dart';
import 'uploaded_maven_artifact_response.dart';
import 'uploaded_npm_package_response.dart';
import 'uploaded_python_package_response.dart';

/// Artifacts created by the build pipeline.
class const ResultsResponse({
  /// Path to the artifact manifest for non-container artifacts uploaded to Cloud Storage. Only populated when artifacts are uploaded to Cloud Storage.
  required final pulumi.Input<String> artifactManifest,

  /// Time to push all non-container artifacts to Cloud Storage.
  required final pulumi.Input<TimeSpanResponse> artifactTiming,

  /// List of build step digests, in the order corresponding to build step indices.
  required final pulumi.Input<List<String>> buildStepImages,

  /// List of build step outputs, produced by builder images, in the order corresponding to build step indices. [Cloud Builders](https://cloud.google.com/cloud-build/docs/cloud-builders) can produce this output by writing to `$BUILDER_OUTPUT/output`. Only the first 50KB of data is stored.
  required final pulumi.Input<List<String>> buildStepOutputs,

  /// Container images that were built as a part of the build.
  required final pulumi.Input<List<BuiltImageResponse>> images,

  /// Maven artifacts uploaded to Artifact Registry at the end of the build.
  required final pulumi.Input<List<UploadedMavenArtifactResponse>>
  mavenArtifacts,

  /// Npm packages uploaded to Artifact Registry at the end of the build.
  required final pulumi.Input<List<UploadedNpmPackageResponse>> npmPackages,

  /// Number of non-container artifacts uploaded to Cloud Storage. Only populated when artifacts are uploaded to Cloud Storage.
  required final pulumi.Input<String> numArtifacts,

  /// Python artifacts uploaded to Artifact Registry at the end of the build.
  required final pulumi.Input<List<UploadedPythonPackageResponse>>
  pythonPackages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactManifest': artifactManifest,
      'artifactTiming':
          pulumi.Input.mapInputValue<TimeSpanResponse, Map<String, dynamic>>(
            artifactTiming,
            (value) => value.toMap(),
          ),
      'buildStepImages': buildStepImages,
      'buildStepOutputs': buildStepOutputs,
      'images':
          pulumi.Input.mapInputValue<
            List<BuiltImageResponse>,
            List<Map<String, dynamic>>
          >(
            images,
            (value) =>
                pulumi.Input.encodeList<
                  BuiltImageResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mavenArtifacts':
          pulumi.Input.mapInputValue<
            List<UploadedMavenArtifactResponse>,
            List<Map<String, dynamic>>
          >(
            mavenArtifacts,
            (value) =>
                pulumi.Input.encodeList<
                  UploadedMavenArtifactResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'npmPackages':
          pulumi.Input.mapInputValue<
            List<UploadedNpmPackageResponse>,
            List<Map<String, dynamic>>
          >(
            npmPackages,
            (value) =>
                pulumi.Input.encodeList<
                  UploadedNpmPackageResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'numArtifacts': numArtifacts,
      'pythonPackages':
          pulumi.Input.mapInputValue<
            List<UploadedPythonPackageResponse>,
            List<Map<String, dynamic>>
          >(
            pythonPackages,
            (value) =>
                pulumi.Input.encodeList<
                  UploadedPythonPackageResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactManifest: pulumi.decodeInput(
        map['artifactManifest'],
        pulumi.decodeString,
      ),
      artifactTiming: pulumi.decodeObjectInput(
        map['artifactTiming'],
        TimeSpanResponse.fromMap,
      ),
      buildStepImages: pulumi.decodeInput(
        map['buildStepImages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      buildStepOutputs: pulumi.decodeInput(
        map['buildStepOutputs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      images: pulumi.decodeInput(
        map['images'],
        (value) => pulumi.decodeObjectList(value, BuiltImageResponse.fromMap),
      ),
      mavenArtifacts: pulumi.decodeInput(
        map['mavenArtifacts'],
        (value) => pulumi.decodeObjectList(
          value,
          UploadedMavenArtifactResponse.fromMap,
        ),
      ),
      npmPackages: pulumi.decodeInput(
        map['npmPackages'],
        (value) =>
            pulumi.decodeObjectList(value, UploadedNpmPackageResponse.fromMap),
      ),
      numArtifacts: pulumi.decodeInput(
        map['numArtifacts'],
        pulumi.decodeString,
      ),
      pythonPackages: pulumi.decodeInput(
        map['pythonPackages'],
        (value) => pulumi.decodeObjectList(
          value,
          UploadedPythonPackageResponse.fromMap,
        ),
      ),
    );
  }
}
