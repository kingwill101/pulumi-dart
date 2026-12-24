// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Container Image Runtime Configuration used with Batch execution.
class const GoogleCloudDataplexV1TaskInfrastructureSpecContainerImageRuntime({
  /// Optional. Container image to use.
  final pulumi.Input<String?>? image,

  /// Optional. A list of Java JARS to add to the classpath. Valid input includes Cloud Storage URIs to Jar binaries. For example, gs://bucket-name/my/path/to/file.jar
  final pulumi.Input<List<String>?>? javaJars,

  /// Optional. Override to common configuration of open source components installed on the Dataproc cluster. The properties to set on daemon config files. Property keys are specified in prefix:property format, for example core:hadoop.tmp.dir. For more information, see Cluster properties (https://cloud.google.com/dataproc/docs/concepts/cluster-properties).
  final pulumi.Input<Map<String, String>?>? properties,

  /// Optional. A list of python packages to be installed. Valid formats include Cloud Storage URI to a PIP installable library. For example, gs://bucket-name/my/path/to/lib.tar.gz
  final pulumi.Input<List<String>?>? pythonPackages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'image': ?image,
      'javaJars': ?javaJars,
      'properties': ?properties,
      'pythonPackages': ?pythonPackages,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      javaJars: pulumi.decodeOptionalInput(
        map['javaJars'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      pythonPackages: pulumi.decodeOptionalInput(
        map['pythonPackages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
