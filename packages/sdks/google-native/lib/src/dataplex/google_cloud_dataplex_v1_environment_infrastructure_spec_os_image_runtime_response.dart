// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Software Runtime Configuration to run Analyze.
class const GoogleCloudDataplexV1EnvironmentInfrastructureSpecOsImageRuntimeResponse({
  /// Dataplex Image version.
  required final pulumi.Input<String> imageVersion,

  /// Optional. List of Java jars to be included in the runtime environment. Valid input includes Cloud Storage URIs to Jar binaries. For example, gs://bucket-name/my/path/to/file.jar
  required final pulumi.Input<List<String>> javaLibraries,

  /// Optional. Spark properties to provide configuration for use in sessions created for this environment. The properties to set on daemon config files. Property keys are specified in prefix:property format. The prefix must be "spark".
  required final pulumi.Input<Map<String, String>> properties,

  /// Optional. A list of python packages to be installed. Valid formats include Cloud Storage URI to a PIP installable library. For example, gs://bucket-name/my/path/to/lib.tar.gz
  required final pulumi.Input<List<String>> pythonPackages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageVersion': imageVersion,
      'javaLibraries': javaLibraries,
      'properties': properties,
      'pythonPackages': pythonPackages,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageVersion: pulumi.decodeInput(
        map['imageVersion'],
        pulumi.decodeString,
      ),
      javaLibraries: pulumi.decodeInput(
        map['javaLibraries'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      properties: pulumi.decodeInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      pythonPackages: pulumi.decodeInput(
        map['pythonPackages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
