// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A custom response configuration for a rule.
class CcpResponseConfigResponse {
  /// The compression algorithm. For Example: 'gzip', 'multi-gzip', 'deflate'.
  final pulumi.Input<String?>? compressionAlgo;

  /// The value indicating whether the response isn't an array of events / logs.  By setting this flag to true it means the remote server will response with an object which each property has as a value an array of events / logs.
  final pulumi.Input<bool?>? convertChildPropertiesToArray;

  /// The csv delimiter, in case the response format is CSV.
  final pulumi.Input<String?>? csvDelimiter;

  /// The character used to escape characters in CSV.
  final pulumi.Input<String?>? csvEscape;

  /// The json paths, '$' char is the json root.
  final pulumi.Input<List<String>> eventsJsonPaths;

  /// The response format. possible values are json,csv,xml
  final pulumi.Input<String?>? format;

  /// The value indicating whether the response has CSV boundary in case the response in CSV format.
  final pulumi.Input<bool?>? hasCsvBoundary;

  /// The value indicating whether the response has headers in case the response in CSV format.
  final pulumi.Input<bool?>? hasCsvHeader;

  /// The value indicating whether the remote server support Gzip and we should expect Gzip response.
  final pulumi.Input<bool?>? isGzipCompressed;

  /// The value where the status message/code should appear in the response.
  final pulumi.Input<String?>? successStatusJsonPath;

  /// The status value.
  final pulumi.Input<String?>? successStatusValue;

  /// Creates a new [CcpResponseConfigResponse].
  /// [compressionAlgo] The compression algorithm. For Example: 'gzip', 'multi-gzip', 'deflate'.
  /// [convertChildPropertiesToArray] The value indicating whether the response isn't an array of events / logs.  By setting this flag to true it means the remote server will response with an object which each property has as a value an array of events / logs.
  /// [csvDelimiter] The csv delimiter, in case the response format is CSV.
  /// [csvEscape] The character used to escape characters in CSV.
  /// [eventsJsonPaths] The json paths, '$' char is the json root.
  /// [format] The response format. possible values are json,csv,xml
  /// [hasCsvBoundary] The value indicating whether the response has CSV boundary in case the response in CSV format.
  /// [hasCsvHeader] The value indicating whether the response has headers in case the response in CSV format.
  /// [isGzipCompressed] The value indicating whether the remote server support Gzip and we should expect Gzip response.
  /// [successStatusJsonPath] The value where the status message/code should appear in the response.
  /// [successStatusValue] The status value.
  new({
    pulumi.Input<String?>? compressionAlgo,
    this.convertChildPropertiesToArray,
    this.csvDelimiter,
    pulumi.Input<String?>? csvEscape,
    required this.eventsJsonPaths,
    pulumi.Input<String?>? format,
    this.hasCsvBoundary,
    this.hasCsvHeader,
    this.isGzipCompressed,
    this.successStatusJsonPath,
    this.successStatusValue,
  }) : compressionAlgo = compressionAlgo ?? pulumi.Input.fromValue('gzip'),
       csvEscape = csvEscape ?? pulumi.Input.fromValue('"'),
       format = format ?? pulumi.Input.fromValue('json');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compressionAlgo': ?compressionAlgo,
      'convertChildPropertiesToArray': ?convertChildPropertiesToArray,
      'csvDelimiter': ?csvDelimiter,
      'csvEscape': ?csvEscape,
      'eventsJsonPaths': eventsJsonPaths,
      'format': ?format,
      'hasCsvBoundary': ?hasCsvBoundary,
      'hasCsvHeader': ?hasCsvHeader,
      'isGzipCompressed': ?isGzipCompressed,
      'successStatusJsonPath': ?successStatusJsonPath,
      'successStatusValue': ?successStatusValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compressionAlgo: pulumi.decodeOptionalInput(
        map['compressionAlgo'],
        pulumi.decodeString,
      ),
      convertChildPropertiesToArray: pulumi.decodeOptionalInput(
        map['convertChildPropertiesToArray'],
        pulumi.decodeBool,
      ),
      csvDelimiter: pulumi.decodeOptionalInput(
        map['csvDelimiter'],
        pulumi.decodeString,
      ),
      csvEscape: pulumi.decodeOptionalInput(
        map['csvEscape'],
        pulumi.decodeString,
      ),
      eventsJsonPaths: pulumi.decodeInput(
        map['eventsJsonPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      hasCsvBoundary: pulumi.decodeOptionalInput(
        map['hasCsvBoundary'],
        pulumi.decodeBool,
      ),
      hasCsvHeader: pulumi.decodeOptionalInput(
        map['hasCsvHeader'],
        pulumi.decodeBool,
      ),
      isGzipCompressed: pulumi.decodeOptionalInput(
        map['isGzipCompressed'],
        pulumi.decodeBool,
      ),
      successStatusJsonPath: pulumi.decodeOptionalInput(
        map['successStatusJsonPath'],
        pulumi.decodeString,
      ),
      successStatusValue: pulumi.decodeOptionalInput(
        map['successStatusValue'],
        pulumi.decodeString,
      ),
    );
  }
}
