import 'package:pulumi/pulumi.dart' as pulumi;

/// Header type.
enum Header(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllFilesHaveSameHeaders("all_files_have_same_headers"),
  valueOnlyFirstFileHasHeaders("only_first_file_has_headers"),
  valueNoHeaders("no_headers"),
  valueCombineAllFilesHeaders("combine_all_files_headers");

  static Header fromValue(String value) => switch (value) {
    "all_files_have_same_headers" => .valueAllFilesHaveSameHeaders,
    "only_first_file_has_headers" => .valueOnlyFirstFileHasHeaders,
    "no_headers" => .valueNoHeaders,
    "combine_all_files_headers" => .valueCombineAllFilesHeaders,
    _ => throw ArgumentError('Unknown Header value: $value'),
  };
}
