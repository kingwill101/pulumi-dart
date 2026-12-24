// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataQualityJobDefinitionDataQualityAppSpecification({
  /// Sets the environment variables in the container that the monitoring job runs. A list of key value pairs.
  final pulumi.Input<Map<String, String>?>? environment,

  /// The container image that the data quality monitoring job runs.
  required final pulumi.Input<String> imageUri,

  /// An Amazon S3 URI to a script that is called after analysis has been performed. Applicable only for the built-in (first party) containers.
  final pulumi.Input<String?>? postAnalyticsProcessorSourceUri,

  /// An Amazon S3 URI to a script that is called per row prior to running analysis. It can base64 decode the payload and convert it into a flatted JSON so that the built-in container can use the converted data. Applicable only for the built-in (first party) containers.
  final pulumi.Input<String?>? recordPreprocessorSourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environment': ?environment,
      'imageUri': imageUri,
      'postAnalyticsProcessorSourceUri': ?postAnalyticsProcessorSourceUri,
      'recordPreprocessorSourceUri': ?recordPreprocessorSourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      imageUri: pulumi.decodeInput(map['imageUri'], pulumi.decodeString),
      postAnalyticsProcessorSourceUri: pulumi.decodeOptionalInput(
        map['postAnalyticsProcessorSourceUri'],
        pulumi.decodeString,
      ),
      recordPreprocessorSourceUri: pulumi.decodeOptionalInput(
        map['recordPreprocessorSourceUri'],
        pulumi.decodeString,
      ),
    );
  }
}
