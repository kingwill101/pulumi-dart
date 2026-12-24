// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_scan_findings_summary_response.dart';
import 'image_scan_status_response.dart';

/// Definition of awsEcrImageDetail
class const AwsEcrImageDetailPropertiesResponse({
  /// &lt;p&gt;The artifact media type of the image.&lt;/p&gt;
  final pulumi.Input<String?>? artifactMediaType,

  /// &lt;p&gt;The &lt;code&gt;sha256&lt;/code&gt; digest of the image manifest.&lt;/p&gt;
  final pulumi.Input<String?>? imageDigest,

  /// &lt;p&gt;The media type of the image manifest.&lt;/p&gt;
  final pulumi.Input<String?>? imageManifestMediaType,

  /// &lt;p&gt;The date and time, expressed in standard JavaScript date format, at which the current image was pushed to the repository. &lt;/p&gt;
  final pulumi.Input<String?>? imagePushedAt,

  /// &lt;p&gt;A summary of the last completed image scan.&lt;/p&gt;
  final pulumi.Input<ImageScanFindingsSummaryResponse?>?
  imageScanFindingsSummary,

  /// &lt;p&gt;The current state of the scan.&lt;/p&gt;
  final pulumi.Input<ImageScanStatusResponse?>? imageScanStatus,

  /// &lt;p&gt;The size, in bytes, of the image in the repository.&lt;/p&gt; &lt;p&gt;If the image is a manifest list, this will be the max size of all manifests in the list.&lt;/p&gt; &lt;note&gt; &lt;p&gt;Beginning with Docker version 1.9, the Docker client compresses image layers before pushing them to a V2 Docker registry. The output of the &lt;code&gt;docker images&lt;/code&gt; command shows the uncompressed image size, so it may return a larger image size than the image sizes returned by &lt;a&gt;DescribeImages&lt;/a&gt;.&lt;/p&gt; &lt;/note&gt;
  final pulumi.Input<double?>? imageSizeInBytes,

  /// &lt;p&gt;The list of tags associated with this image.&lt;/p&gt;
  final pulumi.Input<List<String>?>? imageTags,

  /// &lt;p&gt;The date and time, expressed in standard JavaScript date format, when Amazon ECR recorded the last image pull.&lt;/p&gt; &lt;note&gt; &lt;p&gt;Amazon ECR refreshes the last image pull timestamp at least once every 24 hours. For example, if you pull an image once a day then the &lt;code&gt;lastRecordedPullTime&lt;/code&gt; timestamp will indicate the exact time that the image was last pulled. However, if you pull an image once an hour, because Amazon ECR refreshes the &lt;code&gt;lastRecordedPullTime&lt;/code&gt; timestamp at least once every 24 hours, the result may not be the exact time that the image was last pulled.&lt;/p&gt; &lt;/note&gt;
  final pulumi.Input<String?>? lastRecordedPullTime,

  /// &lt;p&gt;The Amazon Web Services account ID associated with the registry to which this image belongs.&lt;/p&gt;
  final pulumi.Input<String?>? registryId,

  /// &lt;p&gt;The name of the repository to which this image belongs.&lt;/p&gt;
  final pulumi.Input<String?>? repositoryName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactMediaType': ?artifactMediaType,
      'imageDigest': ?imageDigest,
      'imageManifestMediaType': ?imageManifestMediaType,
      'imagePushedAt': ?imagePushedAt,
      'imageScanFindingsSummary':
          ?pulumi.Input.mapOptionalInputValue<
            ImageScanFindingsSummaryResponse,
            Map<String, dynamic>
          >(imageScanFindingsSummary, (value) => value.toMap()),
      'imageScanStatus':
          ?pulumi.Input.mapOptionalInputValue<
            ImageScanStatusResponse,
            Map<String, dynamic>
          >(imageScanStatus, (value) => value.toMap()),
      'imageSizeInBytes': ?imageSizeInBytes,
      'imageTags': ?imageTags,
      'lastRecordedPullTime': ?lastRecordedPullTime,
      'registryId': ?registryId,
      'repositoryName': ?repositoryName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactMediaType: pulumi.decodeOptionalInput(
        map['artifactMediaType'],
        pulumi.decodeString,
      ),
      imageDigest: pulumi.decodeOptionalInput(
        map['imageDigest'],
        pulumi.decodeString,
      ),
      imageManifestMediaType: pulumi.decodeOptionalInput(
        map['imageManifestMediaType'],
        pulumi.decodeString,
      ),
      imagePushedAt: pulumi.decodeOptionalInput(
        map['imagePushedAt'],
        pulumi.decodeString,
      ),
      imageScanFindingsSummary: pulumi.decodeOptionalObjectInput(
        map['imageScanFindingsSummary'],
        ImageScanFindingsSummaryResponse.fromMap,
      ),
      imageScanStatus: pulumi.decodeOptionalObjectInput(
        map['imageScanStatus'],
        ImageScanStatusResponse.fromMap,
      ),
      imageSizeInBytes: pulumi.decodeOptionalInput(
        map['imageSizeInBytes'],
        pulumi.decodeNumber,
      ),
      imageTags: pulumi.decodeOptionalInput(
        map['imageTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lastRecordedPullTime: pulumi.decodeOptionalInput(
        map['lastRecordedPullTime'],
        pulumi.decodeString,
      ),
      registryId: pulumi.decodeOptionalInput(
        map['registryId'],
        pulumi.decodeString,
      ),
      repositoryName: pulumi.decodeOptionalInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
    );
  }
}
