// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A configuration for running an Apache Spark (https://spark.apache.org/) batch workload.
class const SparkBatch({
  /// Optional. HCFS URIs of archives to be extracted into the working directory of each executor. Supported file types: .jar, .tar, .tar.gz, .tgz, and .zip.
  final pulumi.Input<List<String>?>? archiveUris,

  /// Optional. The arguments to pass to the driver. Do not include arguments that can be set as batch properties, such as --conf, since a collision can occur that causes an incorrect batch submission.
  final pulumi.Input<List<String>?>? args,

  /// Optional. HCFS URIs of files to be placed in the working directory of each executor.
  final pulumi.Input<List<String>?>? fileUris,

  /// Optional. HCFS URIs of jar files to add to the classpath of the Spark driver and tasks.
  final pulumi.Input<List<String>?>? jarFileUris,

  /// Optional. The name of the driver main class. The jar file that contains the class must be in the classpath or specified in jar_file_uris.
  final pulumi.Input<String?>? mainClass,

  /// Optional. The HCFS URI of the jar file that contains the main class.
  final pulumi.Input<String?>? mainJarFileUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveUris': ?archiveUris,
      'args': ?args,
      'fileUris': ?fileUris,
      'jarFileUris': ?jarFileUris,
      'mainClass': ?mainClass,
      'mainJarFileUri': ?mainJarFileUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveUris: pulumi.decodeOptionalInput(
        map['archiveUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fileUris: pulumi.decodeOptionalInput(
        map['fileUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      jarFileUris: pulumi.decodeOptionalInput(
        map['jarFileUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mainClass: pulumi.decodeOptionalInput(
        map['mainClass'],
        pulumi.decodeString,
      ),
      mainJarFileUri: pulumi.decodeOptionalInput(
        map['mainJarFileUri'],
        pulumi.decodeString,
      ),
    );
  }
}
