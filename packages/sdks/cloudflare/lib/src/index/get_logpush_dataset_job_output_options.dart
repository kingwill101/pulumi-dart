// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLogpushDatasetJobOutputOptions({
  /// String to be prepended before each batch.
  required final pulumi.Input<String> batchPrefix,

  /// String to be appended after each batch.
  required final pulumi.Input<String> batchSuffix,

  /// If set to true, will cause all occurrences of `${` in the generated files to be replaced with `x{`.
  required final pulumi.Input<bool> cve202144228,

  /// String to join fields. This field be ignored when `recordTemplate` is set.
  required final pulumi.Input<String> fieldDelimiter,

  /// List of field names to be included in the Logpush output. For the moment, there is no option to add all fields at once, so you must specify all the fields names you are interested in.
  required final pulumi.Input<List<String>> fieldNames,

  /// If set to true, subrequests will be merged into the parent request. Only supported for the `httpRequests` dataset.
  required final pulumi.Input<bool> mergeSubrequests,

  /// Specifies the output type, such as `ndjson` or `csv`. This sets default values for the rest of the settings, depending on the chosen output type. Some formatting rules, like string quoting, are different between output types.
  /// Available values: "ndjson", "csv".
  required final pulumi.Input<String> outputType,

  /// String to be inserted in-between the records as separator.
  required final pulumi.Input<String> recordDelimiter,

  /// String to be prepended before each record.
  required final pulumi.Input<String> recordPrefix,

  /// String to be appended after each record.
  required final pulumi.Input<String> recordSuffix,

  /// String to use as template for each record instead of the default json key value mapping. All fields used in the template must be present in `fieldNames` as well, otherwise they will end up as null. Format as a Go `text/template` without any standard functions, like conditionals, loops, sub-templates, etc.
  required final pulumi.Input<String> recordTemplate,

  /// Specifies the sampling rate as a floating number greater than 0 and at most 1. Sampling is applied on top of filtering, and regardless of the current `sampleInterval` of the data.
  required final pulumi.Input<double> sampleRate,

  /// String to specify the format for timestamps, such as `unixnano`, `unix`, `rfc3339`, `rfc3339ms` or `rfc3339ns`.
  /// Available values: "unixnano", "unix", "rfc3339", "rfc3339ms", "rfc3339ns".
  required final pulumi.Input<String> timestampFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchPrefix': batchPrefix,
      'batchSuffix': batchSuffix,
      'cve202144228': cve202144228,
      'fieldDelimiter': fieldDelimiter,
      'fieldNames': fieldNames,
      'mergeSubrequests': mergeSubrequests,
      'outputType': outputType,
      'recordDelimiter': recordDelimiter,
      'recordPrefix': recordPrefix,
      'recordSuffix': recordSuffix,
      'recordTemplate': recordTemplate,
      'sampleRate': sampleRate,
      'timestampFormat': timestampFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchPrefix: pulumi.decodeInput(map['batchPrefix'], pulumi.decodeString),
      batchSuffix: pulumi.decodeInput(map['batchSuffix'], pulumi.decodeString),
      cve202144228: pulumi.decodeInput(map['cve202144228'], pulumi.decodeBool),
      fieldDelimiter: pulumi.decodeInput(
        map['fieldDelimiter'],
        pulumi.decodeString,
      ),
      fieldNames: pulumi.decodeInput(
        map['fieldNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mergeSubrequests: pulumi.decodeInput(
        map['mergeSubrequests'],
        pulumi.decodeBool,
      ),
      outputType: pulumi.decodeInput(map['outputType'], pulumi.decodeString),
      recordDelimiter: pulumi.decodeInput(
        map['recordDelimiter'],
        pulumi.decodeString,
      ),
      recordPrefix: pulumi.decodeInput(
        map['recordPrefix'],
        pulumi.decodeString,
      ),
      recordSuffix: pulumi.decodeInput(
        map['recordSuffix'],
        pulumi.decodeString,
      ),
      recordTemplate: pulumi.decodeInput(
        map['recordTemplate'],
        pulumi.decodeString,
      ),
      sampleRate: pulumi.decodeInput(map['sampleRate'], pulumi.decodeNumber),
      timestampFormat: pulumi.decodeInput(
        map['timestampFormat'],
        pulumi.decodeString,
      ),
    );
  }
}
